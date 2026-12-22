Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935109;
	b=C2b0Dd7ZX0HJfTna4yl3cfUuq6QTPeTxXnLK3EwL1I2iF1GDJzbOazWP1CVz/L2cGp4v
	 jQXDyP/EJdMrMjZIXBUfUCQxoXzNqBYLJjT/SDwdEQkknzab01dR9y1WpWi3qn+8J2AA3
	 115r/QGgnNHflPAQp91Q6tRD+z+AYOlMB1UBuB6NRX8BiLzKlepBT79Cuv1rZLuqGj0iH
	 BeiC2PYg97SK13cD0hGYgKCHBnzlJTg1+31Agc/cfm33LWdjOB5vEOpT7HItM1ontFrxX
	 Zf8VNSN2q7LaWTArDn/Kj6CBZ4isWsfu2kT18DMJ9QAz0meCYrLuCqCco06g1Fo/9pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DKYGCmV8ZEm6Q09dqfqOShk9bXtRrFi0Fi9/RcnOksE=;
	b=nFrLOMxVh4cRk5h3S4cBuSc9PynQskwOksI1M7DVYxKNc2nYPNJ0hI5sCA5aJeH4nMqy
	 mM4ebp2TuSLiDoteU7jdtFC29dvXBIYuAc2tAmMaeYVvQuG7+uK2mDHCszi+I40COJUir
	 a+7RN+AxwP2OEPcWzqIPyH8MdVnQmqG1CiWh8gIhMWPmoFTHx51BeshqtH+rmI4GLRWGb
	 6DKHKv+2fn5a5WH5YSJe1pfpG3SHRKY3Jwkg+UTwaVDoxjUZZo+/7QkYLrfddxgWHqO2t
	 mrpqSWRKZa+LDIsLvdJOcnXtOa4jhSS+sSSNQ6XMzGfofAoCL/LuN8fk3hNIorlKSdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hqLbw6bW;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1B5606A33D
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F1B5606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hqLbw6bW
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f242854902so524305b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935108; x=1798539908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DKYGCmV8ZEm6Q09dqfqOShk9bXtRrFi0Fi9/RcnOksE=;
        b=hqLbw6bWFcqpECe9HT9jEfHkfbtm0e8YlEoHhkFa4wXVhQOOHzyP1B5omAa1BwMvCm
         elwXayRr8PWE3G20562X0c/kzFmh562ZrW4Py5qXxAZXHgVSZyKXZJ/TMmY3cWluN3bF
         KAoO46rp8EyN4SoFn69XC+29aWxOaDRExsnj2RZSuXE/UBgBvwq5VM56VyE6iVz8iSm/
         OoboD8kSaE5tl6Wf8xuCVLMqkTGTy+zmmKjizSepRa/4FPU7nw1bXXgV5yS5sWoW42T7
         oqGlEOsxbCg5cvzXnAmnqc2QubekXoONN/9h7KEmQfkCrqOy1agcq3dOpaGSkkAGS6F9
         VexA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935108; x=1798539908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DKYGCmV8ZEm6Q09dqfqOShk9bXtRrFi0Fi9/RcnOksE=;
        b=I3Kcv5TDSnU5tNj7yTMFkt1oE2lOxS81+fFNeAQhZQ2vcCftqQqMWpEaV6EEj6G0s2
         hiC94M9k6V242z3LN83qHA6RTo5IBqqNdm0+VaxchueEZiDHi12SILWtqqV+K1Rzrz0Z
         04zrGc/Wdx9ixjTMs3H0WYTpuJYz8oUB1eVPmHBndvYdydDE030KIpy3ErSLtxd2/fny
         8x83GDfp13vMtgSACayjyaTB18WMzye4qtIMPp+3SOVq2bKDLX55jPIhLarapPPhW8C5
         gUAjZS0ZVhFd2F+NplXIZ+1FEkcekeJbRJvoXraOrT8zaqZOjUKdc2FSo+yCyAWguNTO
         IkSA==
X-Forwarded-Encrypted: i=1; AL+hErFXmQsBji520FaTYeAD9gX27qPE467EIp2SRg5R4A0AM9etc6r5PEzABYEkZU1GnGmJdPUXHl3I6nUdBTU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5bHAxtiLeFjhbgb2WX8df4qsV0Wr9PMYyhmA32rQTiBfryi+3
	OiO5VgkB1S7fVZVR2cWhg0B3h3Z/Rir97e95w+6RA2/e5rqc56kjO13z
X-Gm-Gg: AZFdTZdkbXFWsUoxBjV/9oWrLOFKRB2XVAE3oIliTboFjBNiLLAFuiRCO0ooBBc8JrE
	upqcd6Ctwo4RnqokY0zi0+/Q+pYGKR/toPRc7efGTvAos5HomX8eWvoWS0hdg4ewYyOXHn8VuLQ
	teLnqNUp4N2e/iFqoMw0LzkKVTMhIHcfNpE/elC7TDEXqRUuCcb3rUSqTk6OCgL/O1tuHc1OFTZ
	mv4/qxJAqXyp5WAZtHbGFMEzqBvLl7pvibtDJsVRTT7W+tju+UwAYdV8SygIN5U6Z0VyOdMMJ/x
	8MehZ93JqSRzLk18vAdak9v3sTixwI3+ZSIoaws0Mz50LaRYuRVbQOaK5MuNFnnpYUvqeDdbDTy
	8agZWung6HJyhkTXs29Nv6vafToYnj9gvSyu6aruATU7AQjrrh3ZQ90FesLlBSP6J5AQDQI9os+
	6F7o903vyU/zF36DEuN8yhAwwTNWGaiicJ+U5QbkJo8q8O7SlHI+JVJeqQtLOrT48vQSTLYDnRc
	Raz9Cp1qpFb/2e5X8zBJMg4Rg6k4hy7my6LdGaBqvPJtqLKnAMRHa4Fh7szgfVbZqVf2hLr8+bx
	zoHjpv+W01ZxwmQdtNYaOrZeqH7gVlMc98UTN2NqR8j01HjMtupj0yjZ
X-Received: by 2002:a17:90b:2807:b0:3b9:b938:9035 with SMTP id 98e67ed59e1d1-3bbbb7de9b4mr1513852a91.57.1797935107906;
        Tue, 22 Dec 2026 02:25:07 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.25.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:25:07 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC v2 07/15] pseries/papr-hvpipe: Return -EFAULT from write() on a bad user buffer
Date: Tue, 22 Dec 2026 15:53:54 +0530
Message-Id: <0db1a38c0c66799228be5e4fa84a465d17a330d4.1797933993.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797933993.git.ritesh.list@gmail.com>
References: <cover.1797933993.git.ritesh.list@gmail.com>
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

A write() which is given a buffer it cannot read from, should fail
with -EFAULT. That is the error for a bad address and it is what
read() of this file returns in the same situation.

But papr_hvpipe_handle_write() returns -EPERM instead, which wrongly
tells the user that the write is not permitted.

Fix this by returning -EFAULT.

While at it, keep the return value in a ssize_t. It was an unsigned
long which also had to hold the negative error codes.

Fixes: 56dbc6678bbb ("powerpc/pseries: Send payload with ibm,send-hvpipe-msg RTAS")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/papr-hvpipe.c b/arch/powerpc/platforms/pseries/papr-hvpipe.c
index dc3dad5205b0..8f9a7c11ae16 100644
--- a/arch/powerpc/platforms/pseries/papr-hvpipe.c
+++ b/arch/powerpc/platforms/pseries/papr-hvpipe.c
@@ -257,8 +257,9 @@ static ssize_t papr_hvpipe_handle_write(struct file *file,
 {
 	struct hvpipe_source_info *src_info = file->private_data;
 	struct rtas_work_area *work_area, *work_buf;
-	unsigned long ret, len;
+	unsigned long len;
 	__be64 *area_be;
+	ssize_t ret;
 
 	/*
 	 * Return -ENXIO during migration
@@ -329,7 +330,7 @@ static ssize_t papr_hvpipe_handle_write(struct file *file,
 		if (!ret)
 			ret = size + HVPIPE_HDR_LEN;
 	} else
-		ret = -EPERM;
+		ret = -EFAULT;
 
 	rtas_work_area_free(work_buf);
 out_work:
-- 
2.39.5

