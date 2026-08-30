# بناء صورة النشر (تطبيق كامل: خادم + واجهة)
FROM node:22-slim

# 1) تبعيات واجهة العميل وبناؤها
WORKDIR /app
COPY package.json package-lock.json* ./
RUN npm install
COPY . .
RUN npm run build

# 2) تبعيات الخادم
WORKDIR /app/server
RUN npm install
WORKDIR /app

ENV NODE_ENV=production
EXPOSE 3000

# إنشاء المشرف الأول (إن لزم) ثم تشغيل الخادم.
# يقرأ SETUP_USERNAME / SETUP_PASSWORD من متغيرات البيئة.
CMD node --experimental-sqlite server/scripts/setup-production.js && \
    node --experimental-sqlite server/src/server.js
