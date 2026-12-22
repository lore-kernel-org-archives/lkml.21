Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925646;
	b=LaNrCHkYTT0d3TD2TvthGlETWMhdZn9awCe0u5DWBEj8iRDNEoGpvAli6L+3RzI6JdL5
	 tQ6Cg3SDuqpH+TA+9/Fw93JGds6MMnECaflJBW2Th5LCwo1WJgFZcb8PatN/NoSi8UV0+
	 MA6F75d2uvaNhWxg2BLVmo4Gs6YSNH43XarnMRt9IK5L9rj0LQFcjsvvcGhao9Vr5TI2x
	 UuwneC8ZWFlG1+H+SvKI00bpUyslxzZtQ9MLnxgyI37rqDfc7qrBuLT97UZ9kQCSyRXyS
	 RZFGnfM48qoVg+aBtmiCawTDZrW1KjYjtJ1ar0aOw+8aQC2nhlsTStxjX6ozSvnKaGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uS13qqQOzPzKkVP4F9NOWQ/EjiXX40ukjGmP5Xyct58=;
	b=FusGfbv0Uwph14cG3xAT0IYd4RvsROlVrMSU9pP9w/FBlnTXF9l9c1Q4F42Y+/U71kIm
	 ncvPUNU7DuAyRSVMVUx2raeNVRMxkG5ccgJLJuUQ+v7bw/5mNYCXDCGXVLPgerEzt21ry
	 c5qeOLpTA1dtbl/KYP741Las1a/f6E4wCko7HCVqBGZ4mrob9chPUgzajwY7c9aIcIprA
	 EJavJ8ZMRYinSP5ky/ceKZMfk1mDuuKwGuTlXnWajbEDy6dOwQicCo6Tp0XxbbBsdeme3
	 vPK7T5uNh3ZSThxNHKbGRuuQje3ueVUdzLEwNuXxdXOcKXQlor2GtxIOZRi1puBXHCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3qEqLAP;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A50606A6B1
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A50606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3qEqLAP
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso233016f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:47:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797925645; x=1798530445; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uS13qqQOzPzKkVP4F9NOWQ/EjiXX40ukjGmP5Xyct58=;
        b=p3qEqLAPULLmMUVt96FtJwpB9ADFtyQ10ujMlhsI3BfnWrWBEemMuRQLR8TwINqSn8
         lml9z6DQLFmqW+GwM5gLcre2yC5DeHoYfeprZ500gqXRHOYJb9E3AzCsSBnqopehhOWx
         4Q6ihb3L3wLRl5MvHIK2cGisvK0t6mO5VlH6+rPtKRSPyNonSFxRexsofdhvtasCVcdU
         mR/3glZTkJBvmlPMWSHgUMUuqHlpSlTw6Kt5xwAw7lSGp+MEZYK2Jhom3fWqEB8uKRqI
         SAjobQ6eD3GYM9AOJTo8hUum2C+vG9TcaQCuIVSTOvRLj/Ci3hYDSGUOPLad6s5mgmHp
         It/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797925645; x=1798530445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uS13qqQOzPzKkVP4F9NOWQ/EjiXX40ukjGmP5Xyct58=;
        b=DrzxyD8uCLn+5/4Emvz6uRpycnhC9K8ZZwLZf9HqEEc79XS5Z5yumbotdMdf6cNUst
         wLBfDohxwr1kX1USSajzcfebj7fKllW4bAnh1TAGEFSBYRALlMqCnsXK8PvRrfi7CU2R
         Y5iyoUtpDG3r867+Re1kFg8sq2mFjoXixtQCA8B0ynoSHgpzrKFflM3BHp1yQ8/werCf
         hG22IFmcuyaw5tC1uymxOUb6/JlYk60YqLIFs8FZ+zXPaxUZ0QAe2xIkqLFLMOP+c/3/
         //hFT8tfjz9fEuac57BA0ftZMZSQULrXi8kqFvZOyagE5jztxZf7/2/+t3tgArl4q2V8
         6kGQ==
X-Forwarded-Encrypted: i=1; AL+hErEOJODv5kisQ2nNlXjEPjCGxDFalt/2+rZc6m151XYq1EyLpfoMZb0PCFw2uw/2ATKE+wFxbTcdmpb5b9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGE5G/WC11I3J3IwnmGjQ2qBcmgjwmZsTyf94HbfgFOqstdPDej
	y00m2ucsQxcYVbpZWVKBjzwJuzN63ZXVwcDUTmOduO7HxfyBiKbmH00z
X-Gm-Gg: AZFdTZe6A22Uefqll5aLqESzAMTDs7IMO+Da/Scyc1FV/3vOAywGbbx3BVTHNPMr2u0
	Lp+K3LEauUoCarxw9Zef8hxRcoPcMFnzhNIeEYD89fAGRf9UzJWDh2z1j1CGHBQYLocFzH04Ceo
	YWA0UuHMioAx+DP6ZNPcYMzbf0UH2XnKx+bXgYbzTFKm55b4O38KmrlHzTE+XknK+B0NcmFpXfL
	2KJpdjbXJ4Z1sAR8UaqfL72JBXAsBLoc2U2j7U554HR2jZqnbyWvRIMizKWHPTXr1R3cf3ZQ1nV
	3LrCyxYLOxmVyG/QLNHJ1VHzJQIhzMRp7ihI+XAQfYs0QGIJMj2n884TqKXco28jHYa4V/N3zLH
	xHKWs+MrpZzY/GJjfgX0siLI271T0UWygFxJYAWOapE9R1+j/Triy8v7wLo0oYrIiVYIcad1ywQ
	YybxtOHcgGD2OBgndTKs/C8WzlCA0uw4Lqa8YVuhmOr+qhcH0PN2KGe+Icb+URmBY4puxYaxbVA
	7V4qWg4bCwa/coBKFlplZqTbwO+BPcB0y7JOzCp2A4NK0lJWMz04IxuSsFYluklEEClvWYQlE3w
	PPkawSA8EsoeNaHH8xojSSFlkHJVWK8NqgWxdT1/qefEbyZZFK/l8CjXfjAa8ByKC4WdkSbkmY4
	E3e6XE7Gj9rqiFYcUfsH52vvGqg==
X-Received: by 2002:a05:6000:2997:10b0:4b7:760c:70db with SMTP id ffacd0b85a97d-4effb7a700cmr1342665f8f.4.1797925644742;
        Mon, 21 Dec 2026 23:47:24 -0800 (PST)
Received: from raspberrypi.tail8df3e9.ts.net ([5.195.128.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm18540519f8f.19.2026.12.21.23.47.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:47:24 -0800 (PST)
From: Jizon S Arakka <asjizon@gmail.com>
To: asjizon@gmail.com,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] platform/raspberrypi: vchiq: Deliver a completion before releasing it
Date: Tue, 22 Dec 2026 11:47:04 +0400
Message-Id: <20261222074705.175565-2-asjizon@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222074705.175565-1-asjizon@gmail.com>
References: <n>
 <20261222074705.175565-1-asjizon@gmail.com>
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

vchiq_ioc_await_completion() releases the message of a completion and
drops the service reference taken for a CLOSED notification before it
copies the completion record to userspace with vchiq_put_completion().

If that copy fails, the loop breaks without advancing
completion_remove, so the same completion is handled again by the next
VCHIQ_IOC_AWAIT_COMPLETION call, or by vchiq_release() when the file is
closed. The message is then released a second time, and the reference
of a CLOSED notification is dropped a second time, which can free the
service while it is still in use.

Release the message and drop the reference only once the completion
has been copied to userspace, so that a completion that is handled
again still owns both.

This was found by code review with an AI assistant (Claude) while
auditing the VCHIQ character device. It has been build tested only
(W=1, arm64 defconfig with VCHIQ_CDEV): there is no runtime test or
reproducer, as it needs the VideoCore firmware on real hardware.

Fixes: 71bad7f08641 ("staging: add bcm2708 vchiq driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jizon S Arakka <asjizon@gmail.com>
---
 .../raspberrypi/vchiq-interface/vchiq_dev.c   | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c b/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
index f1c9c0d4b..ac81014fe 100644
--- a/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
+++ b/drivers/platform/raspberrypi/vchiq-interface/vchiq_dev.c
@@ -539,17 +539,10 @@ static int vchiq_ioc_await_completion(struct vchiq_instance *instance,
 				break;
 			}
 
-			/* Now it has been copied, the message can be released. */
-			vchiq_release_message(instance, service->handle, header);
-
 			/* The completion must point to the msgbuf. */
 			user_completion.header = msgbuf;
 		}
 
-		if ((completion->reason == VCHIQ_SERVICE_CLOSED) &&
-		    !instance->use_close_delivered)
-			vchiq_service_put(service);
-
 		user_completion.cb_userdata = completion->cb_userdata;
 
 		if (vchiq_put_completion(args->buf, &user_completion, ret)) {
@@ -558,6 +551,21 @@ static int vchiq_ioc_await_completion(struct vchiq_instance *instance,
 			break;
 		}
 
+		/*
+		 * The completion has been delivered, so it will not be seen
+		 * again: only now release the message and drop the reference
+		 * that was taken for a CLOSED notification. Doing this before
+		 * the copy above would do it twice if the copy fails, because
+		 * the same completion is then handled again by the next call
+		 * or by vchiq_release().
+		 */
+		if (header)
+			vchiq_release_message(instance, service->handle, header);
+
+		if (completion->reason == VCHIQ_SERVICE_CLOSED &&
+		    !instance->use_close_delivered)
+			vchiq_service_put(service);
+
 		/*
 		 * Ensure that the above copy has completed
 		 * before advancing the remove pointer.
-- 
2.39.5

