Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442528;
	b=jStWG5GPpmI7Aai8qyhOo9icMETafv+MLxo+BjWlJmrTXdSqg2+aoluEsVXlOiGJVdEB
	 jcJjRlbRQfna1wRpMeCNJkAyNO4TTuCa9Dlb0nixDnNgOQqCvNB2ni1jjQ2nytAevEJ+s
	 HMwXk2zzQyj34yX/wdwF8Jbcjywqwrnxt0+OXo6oFh8HN4l2xx41oIFbt5NevC0q4PExS
	 mqGWWD3KdZggH+qbH2w8gjdDmqk9X7xYU+yw38RQgQgU+haybd6H4UCqFIN+KvPglWV1q
	 On7HnL08tsFY/h9FxZWN6k3/bG3wNNrwAR2/YHbCn4PfE+iqtgeNyI6p5VluzyZkVxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qseIrDHEKE/4E74KD6x3KHKMVn6nmsu0BCPHfBmQ2VQ=;
	b=5W0W8KBXhHFHJYKKvdnfIc9M1B8I47Q/VvsZwwFo5sQGkrc6Rq7qqzOTMNStQ+Mxii4q
	 lTDTEMFWMDCFkMdpvO1zvnT76gc1uJ7J/VhofT+7vBQaLOTBvwF3ljwV2U25LW/LMQ6Fa
	 hgVnSq6U9aUUwNPWET5VRrwAQeoTKQbQ8SARG3JaOSrwm/JHDE5MwdOGkCAapxkqDJClP
	 oXAnjV4MH0j35ZeAsig3GXgus7M5Adzf2XNIwVgpGxrLk0E+NTfEv0n4km2pjR+ui4c60
	 rlM+imBz3ExFc4dBVXH7QfIPYUJU1FSjuoYfqJFp/5QI9uo63QmipQ85ad1a84savWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ioF93p/0";
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B78606A68C
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 07:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B78606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ioF93p/0
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92661384fa1so29720266d6.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798442526; x=1799047326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qseIrDHEKE/4E74KD6x3KHKMVn6nmsu0BCPHfBmQ2VQ=;
        b=ioF93p/0qMR3TDN/sMMzjcXjRHyi4ICQOvAFhMCJANwnEHPZrfXe4k0n/Y713XHytJ
         DUccOjHB3YxmSEkJY++wwXMhi9Ls9NQA5K7b6sCBfGtlgJobMWbH7Z1TcKU7Wf1igc9F
         dKhKQKaAIw6OMfGAmY72be2MSMBIseBMBYqoSsssE0LfBFcXyxLLZlRFPBuYtxbnSloi
         0ChLYrJn1/y7uF1ewRM9JhkHRfHRLp1lHn05mq8tMJvZ3NfLfGnoicY9bupE/06mMY0w
         jg+WoQ7yaveMPw9SRXHHR/exE8aclSTOWe6clijwydxgx48YL96i/lqPBl3B2RvGaNud
         B7tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798442526; x=1799047326;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qseIrDHEKE/4E74KD6x3KHKMVn6nmsu0BCPHfBmQ2VQ=;
        b=gkyHQsLLg3QlwyWR9phq69UoKJusionvBDQVZkdW6UjSM87Co8lpCADsafW8QbEEsk
         iB/SPioswOm571c8KoD2KFpPZcYn5mQ9hCgcNIbj6lw55hOerQGYkTvZSK1uZX8ko5bd
         SNxFj1LCdRz8+HhoYpI+F5TCY0/JXdHKAlv1Oi1fakJr2F2Or/XzVQPZyilgOfOGgft7
         wy/2vZHxhhUza1PaPu8//vdLDPDbNyn+Ko8E3bq49h0ZpXSKUw0GuBaTZA1C6pqjKWJC
         RTGiCEOgXgu6LhWljztS9Rvh9HIUomtDZ9/mFhX4UHKVuHEqUz0Ovd1jHCjj29UI9eOq
         6toQ==
X-Forwarded-Encrypted: i=1; AL+hErFmVo5Evt80UEGWnQy/uhmdhQ4HGnwZMbIqvO4p8ZQAK9Cp/M5DtRMvPtytaY/THrhv8M3ooF0+y86bKog=@vger.kernel.org
X-Gm-Message-State: AB4q+uFp1uFHfL2BjhrL4FdIBfhxCEa9MdNkQCefFdbgGYBx8ghG+TUA
	2BwIjZUVgi3cFq2TeNonrkDrET/WfgVj+3LgNaRkY0PVP+rKswbmSmAGDiWZinkc
X-Gm-Gg: AZFdTZex3cwIwV39ZIdXQB+FDgp0JOd/hxdpv719zNKz/UAyb78FeXNKU/T1O7Gkogo
	HQOBp770JYKcECYzsQCnnGwldU5OgsjmGXMZcmSB43a45k1SthxWnZM5F1xeCNQd+HI32+mVoh6
	Kbw6Z6A94+0tnJch5r1G5xcbg0w6Bj3Wv7OEg5xlrjQzTK0ykIzcu3bXmwLnYebIgabnHZg/BW3
	xm5P2FV8FwH9RIucHe/bNXQynfxNcLbLlzYP3it+KGwx433BuLsdfTMSUSdXzqOhuWxUPjVsNWy
	2sVRvziwi1fOFDDpReUgeCPcw00lBQP+V7kdsTFP7oNZXoNaSXVbIuJZ2QUZ9j7qwThjejG5GGE
	b4JsDG7JIqKS1G/fvgHWQ4TVZkVOfPPdsx0FvjRaqfVM3b4nrx1MoUl4spwhm/Xqbg/khkAnXwW
	ZWh/7ZtgpGh7oAUSJY29AbxEcQxtvWqY7c0SHXwd0ir8yJnURoDfJh+s59EMKCDQIR1RNe1JUDd
	gAbJX2/JTAG4JSo9/GroqKJUDkKR5r9cFAH2ysJK7bd674sKB4DRvUFEat7/wuUqE2FXRlQLUMQ
	JYdOmk3IVCsq/LMgObGrLT2iH69CqXYYo6TnDRhjbsnsKkESLtTaEApQa4SaKhwQ/WQnzP4/NmA
	LGT1aAsrMnU1EuWWEeOyNSY9Pypuu
X-Received: by 2002:ad4:5ccb:0:b0:926:4fa4:b2dd with SMTP id 6a1803df08f44-9264fa4b49emr271299676d6.8.1798442526357;
        Sun, 27 Dec 2026 23:22:06 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5b2bsm225052076d6.3.2026.12.27.23.22.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 23:22:05 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Beau Belgrave <beaub@linux.microsoft.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tracing/user_events: Propagate copy errors in user_unreg_get()
Date: Mon, 28 Dec 2026 15:21:54 +0800
Message-Id: <20261228072154.43559-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

user_unreg_get() checks the reserved fields of struct user_unreg
before checking the return value of copy_struct_from_user().

When validating an oversized structure (sizeof(*kreg) < size <=
PAGE_SIZE), copy_struct_from_user() can return -E2BIG or -EFAULT
before copying anything into the destination. Without automatic
stack initialization, the reserved field check can then read
uninitialized data and turn -E2BIG or -EFAULT into -EINVAL.

A short copy can also leave a non-zero reserved field in the
copied portion of the structure. Since copy_from_user() zeroes
only the uncopied remainder, the reserved field check can mask
-EFAULT with -EINVAL.

Return the copy error before examining any fields, matching
user_reg_get().

Fixes: dcb8177c1395 ("tracing/user_events: Add ioctl for disabling addresses")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
Tested on x86-64 QEMU with GCC 15.2 and Clang 21.1.8 + KMSAN.
The partial-copy test returned EINVAL in all 64 runs before the
fix and EFAULT in all 64 runs afterwards with both kernels.
All seven user_events ABI selftests passed before and after.

 kernel/trace/trace_events_user.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace_events_user.c b/kernel/trace/trace_events_user.c
index ed6944bf7..ec55d35c7 100644
--- a/kernel/trace/trace_events_user.c
+++ b/kernel/trace/trace_events_user.c
@@ -2659,11 +2659,14 @@ static long user_unreg_get(struct user_unreg __user *ureg,
 
 	ret = copy_struct_from_user(kreg, sizeof(*kreg), ureg, size);
 
+	if (ret)
+		return ret;
+
 	/* Ensure no reserved values, since we don't support any yet */
 	if (kreg->__reserved || kreg->__reserved2)
 		return -EINVAL;
 
-	return ret;
+	return 0;
 }
 
 static int user_event_mm_clear_bit(struct user_event_mm *user_mm,

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.53.0

