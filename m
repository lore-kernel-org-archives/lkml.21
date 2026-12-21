Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816203;
	b=lguDYUNst7Rj5UAzbO4AOuV4gT4WSA8gAQjWV9lqejDFaTn8wX7O4gxr7czlybfjvb4R
	 HqTLmqzOn5TxVY+GUghVRddoWx4DUe0ry624ARh2vnqlvBTjvtbRJR7cVyqbSETb7F90s
	 GvLLt44raTDZgzI+nMXaD3SXzz+OLj7JgReSyfL8QCpJqAmTCa2FVhlZz2dp4haDHOYRM
	 4/hI021U3XxA9uW7+PDhISrAVZ2fQRKj+Y3GqMXik5lVJxj7JvkVA7BOZytshYGFoWfqC
	 S9qOLyJ4P6ETBpDYS1059mIUSaffLJtBGNOFdxINxjgJUTcDYwncHuYxMJ1QO1Pg5jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wkWa8bih/Lavz5nXNa+VKOmRQSCB+PNYOTOhczGxHDE=;
	b=o+DBLYCJZm2Yo42W+FQtgj2YGiiDGQKJpH/XD9cKUfv7cvv4pliBl7kREf/tB1hsI++7
	 Qy7ycysfA0+EVV/hr7HMeYp7B95ZoNuu5ZBJfj6K3HloG+8zTbPYD4yvjc0LPJR3jeYhW
	 3HIdRjizFdOnvkNQvtp+Lwb44T39iILSxwR7AJxXltTSMkxhzapBm59X545MyFSLdX9Iq
	 ebUw1UxeKfAatYn8ZIwDEzFJ9oHTdl504mafadQnEuBPQQhrJ5tzhO7vEvXQ1ig0Sj85n
	 gQsk1obqgrUnm20CHerk0VsviGVJPqNg0/m7VsllDd2NZZ7QGrgqEMQZ4Ao+jMUHA/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufE5JNrn;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCF4606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BCF4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufE5JNrn
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-923e49b8d97so26028616d6.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816201; x=1798421001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wkWa8bih/Lavz5nXNa+VKOmRQSCB+PNYOTOhczGxHDE=;
        b=ufE5JNrnescOWw/YfB5Rk0dX4dzBIzSkReJWMlbsB+4mhRGduAKiMsLUi3ZBNDnNZh
         yDJlRjsH8zyNgOX1mrGKCHcuNlH2jkZF0SvIMT16pYxdIVXubbv7OFWPQBzVZ9SLA2rv
         95A3MxVHWe6LeAMBpT1nW3T1ByS90/SjDBB2idryrvlfknnEbMf/7GUq8SqT6wD5XY7f
         97xsV07ay8BBf5C+SkcMXGvU2m2oWqvxA+Puafh3cP2oYfFrokDoaXldNdNQnPRp0PYM
         0HnkdXXYEeLRj8zAPXi6rP7tN7f3TsS27lK6ioTcGjJktXZRwdsnAJvn8vEItG8W19VW
         NuNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816201; x=1798421001;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wkWa8bih/Lavz5nXNa+VKOmRQSCB+PNYOTOhczGxHDE=;
        b=rP+7klSKLNutzrtB8beo/p6VAsg3522bB/K86w6JbJ3L6jBrWskvzp1xNI35xl/35q
         yuEyGu4oO3ZlFtIESCRWSI0OsdcUgJkXKWh3ttYdg+AXDWDL/keYiq/mAAaZUWX9sjHu
         6mSH+D9LTEB/HPKRnv1T9A3CMNFQmf9pvcYBumLdEH7rI8wSnyrD4IfCXJM8I42Ls0eM
         QOh5fnK0vWBdq0nei9wtkp1xhnJaLLuKv4fRb0DHLU6/20CyFe8n0fopyeMvg9QdyRLi
         4o4Ai3yUHYgddl+Ga933Dg85CURUwFEB+5pqIvMDeYyFL/Ahy18I4V+3G/LJpaLXPggd
         190Q==
X-Gm-Message-State: AB4q+uGPvcKS05U86Up+hp8OCShe9xD7eVTeJskV34q8TTcqr+NczhAv
	Ro7PyKD6XPE8JYjcCdHnYFF60M0nfyZloNNKazLMvXDlk6qZSYrdIHVn
X-Gm-Gg: AZFdTZd0twx1YsHMclWgGzEYNaZlzvxAxUuDUwHqimmZozGi7NSzk09WUNLyhUpNO2a
	FkUinqpG+w94a24hP+1lFAFYOFjuJ6oEtpDUdarhCKpZo0NX63bqkj1QCZSnFx3D5FAA9OaYZ1H
	7KkKPMjSBnu4VEohyF0TV9LoYayp0et5VkBZwtbfqFgxsCvHAZAf+laM2i7fHLkfWlF3/QiJtxR
	DruPBXPhVqS8wXu9WAY1VDAbnzGGyJWVUsaPabyZUTQjAoZ0iJkX1txq1XKYoai9qbLwD4EH0QE
	zy/oXDO7m/3eRmIX4XcOvATP9v4eSiJOaN4SfCN+wcclDsJBlE3ZyAzHWnEooN2XfFfaQhTDx6c
	9nEYo82QzZyhij1aMl3BdzwmTVGAWynCDTlSFJKMMR8w1wtgReFROt4qOPIlB8hMQgOoMBZsjW9
	a7Twz/8WuT0EAtWS9qc9V5/p+4PkrY+NoWDrmzo+zxTCMSSv3bt91Ie6tENc/3KOjEuk6Z+C5Q4
	ubJWTPYE/BpJu/3haXrug8QokGKsr4WFfrUGU9t7RqUFgu0ohK2s4QW2ghpV76GYaClR0WkPSrZ
	8ZgaXI94TDX2Gjn8wi2PVrCPvuXtXDZSUanWu4rotG/NHRycSwhmIIHwISee+/JsV2//7HLHjlF
	17qRV7bMkaDqN3dL0u3KCyFg2Ds3j05XDFnpo58V4RdRJ0+V4SvY=
X-Received: by 2002:a05:6214:3d08:b0:924:8fab:cb9d with SMTP id 6a1803df08f44-9248fabd07cmr27126426d6.48.1797816201536;
        Sun, 20 Dec 2026 17:23:21 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247821802fsm37273506d6.9.2026.12.20.17.23.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:23:21 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Brad Warrum <bwarrum@linux.ibm.com>,
	Ritu Agarwal <rituagar@linux.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] misc: ibmvmc: serialize VMC_IOCTL_SETHMCID
Date: Mon, 21 Dec 2026 01:23:13 +0000
Message-ID: <20261221012315.23719-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ibmvmc_ioctl_sethmcid() reserves an HMC and sends the open message
without any locking. Two concurrent calls on the same file can both
see session->hmc == NULL and reserve one HMC each. The first HMC is
then unreachable from the session, so ibmvmc_close() neither closes
it nor clears its file_session: the HMC is leaked, and a later CRQ
reset writes through the stale file_session.
Both calls can also pass the ibmhmc_state_initial check and send two
open messages for one HMC.

Serialize the ioctl with a mutex.

Found by static analysis.

Fixes: 0eca353e7ae7 ("misc: IBM Virtual Management Channel Driver (VMC)")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Not compiled: no powerpc cross compiler available.

 drivers/misc/ibmvmc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/misc/ibmvmc.c b/drivers/misc/ibmvmc.c
index b31efa87e..7c9a8c0c4 100644
--- a/drivers/misc/ibmvmc.c
+++ b/drivers/misc/ibmvmc.c
@@ -26,6 +26,7 @@
 #include <linux/uaccess.h>
 #include <linux/io.h>
 #include <linux/miscdevice.h>
+#include <linux/mutex.h>
 #include <linux/sched/signal.h>
 
 #include <asm/byteorder.h>
@@ -40,6 +41,8 @@
  * Static global variables
  */
 static DECLARE_WAIT_QUEUE_HEAD(ibmvmc_read_wait);
+/* Serializes HMC reservation and the open sequence in VMC_IOCTL_SETHMCID */
+static DEFINE_MUTEX(ibmvmc_sethmcid_mutex);
 
 static const char ibmvmc_driver_name[] = "ibmvmc";
 
@@ -1222,6 +1225,8 @@ static long ibmvmc_ioctl_sethmcid(struct ibmvmc_file_session *session,
 	unsigned long flags;
 	long rc = 0;
 
+	guard(mutex)(&ibmvmc_sethmcid_mutex);
+
 	/* Reserve HMC session */
 	hmc = session->hmc;
 	if (!hmc) {
-- 
2.34.1

