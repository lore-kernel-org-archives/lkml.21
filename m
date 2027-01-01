Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796171;
	b=KdyBwDKOm80zdoD9rhB42t9LqB2mHhz/RMfXAGaPqDNXAkiUbDm3mdBS8zLPDMiG/1Ei
	 nlWbIPMevmw81ldRXE5lzPoBLHJN5G7N0pw76HZAqraGMu3gN56DF8LTMQhKCVNXh0Gka
	 /x9qgA0aAHvK0lyf8tlXIJ2Gw4J4KSz3cCngr9DVae+lPxIHaQRe7RiVOdTjgMSzVbtE/
	 b56gU1CQKosa7TusYd6IEOeJ25qSzre1WfhGwNPcEWCAXzVMGzVpZahHPcimPJ9vekaHD
	 YYUyy/7J8PISPlw/8eRZ43vywDBBHizqxRvugJLh73KleelkSXvulx2DcGr5b99jyjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2f+Us3NLhteh/QSfYho6FPXa7r/N2tZ/lI8z2AYUn0U=;
	b=hHCI5+ifhfGCIzl4lBDkzn3ZdZGz5eDcPrbjNLYUZl+r1gEbQ/V3PYLvYWGh5OPg/vgW
	 YPG3e3jFcprFu9AMQx1LeDNxIn6P7Vp9eECRM8eYnxqMb0qj9qUeSZ6WlenW3ZH3s4RMF
	 zjE32U4pBucPZ9cPbgiw4JTqUaUa/jrP+sz/tUqTY8CwYEz1i+ZNZ/HhWg8K3jydN5oR/
	 vOJioU4sUER/Wc8j3KpiIx6T7etnDOpdhtfED2szEXRy7lSWAeZ6nqEy1+mgmnTd2za5V
	 7r67wo6Bhs42y7Qot5Wt5sAoc4BuKdX43cH0ZKhf7QAsGvJP8aH8pt20VQivrLIW99g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0knunWrq;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2658A606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 09:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2658A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0knunWrq
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ab8092b33so13039516eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 01:36:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796170; x=1799400970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2f+Us3NLhteh/QSfYho6FPXa7r/N2tZ/lI8z2AYUn0U=;
        b=0knunWrqQIBi9JTjfZSZBOBNPgu6EU6h4vw+EXOafWK/3meM74qdY5fN1f8gWq6tIt
         GM0B7pb7DDZROdUIDRhelYmf7UZdbB61MEuOPVY6XEr+JXUEiH8RuMERRuiu6tOf0lVo
         scbv8dnXZCwTVSkp4OvY+uDBY3nE0RgoQPeSQmsdmcwNbl9yKMNLY3rZvKKWVkvLL+mY
         Tnoz8bgoq2rVwMsAbyX6XV/MMj8/Yss5d7pDLHuDbhIIyrGmybWG9ZcVi3yUq23ONisk
         NniSPdT5LJgJXJCce/MMSG8T8Ipp35rlA0tdqY3V7dNN1MVNjogvpLOvTjdlfy38bD7N
         D3Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796170; x=1799400970;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2f+Us3NLhteh/QSfYho6FPXa7r/N2tZ/lI8z2AYUn0U=;
        b=HIBfA/mTuCYsrQ9LfBhhE1LcYXP616ryO9QA8qwALnKzbgc/Nj6eaIe1dka2jqG3I3
         3QNhzVk23oSiiOUIjT6qMpEdaTNrdDi6Z0fvvnDdvxXcM9Al6b49Sd6z8gSV2Aupqk+g
         iHyxeJ6ozNiPE8IHKDAqsIH4tVftpsTLL5y4+W2n1EqtI7rXWIXu14DKcZol+eaWwmXm
         mrfnPlGSqYVYMwu3fdk+JP+MwLQxxU7KbLqaAUq+bMczIZTDubAf9StEQxe4GPt+Sa5O
         6gbuK0iQ3MZaT6lbxvrf/o6ogVYXmwfG3h3dI6tiDDN6nIaBumj1/eYAtJRDiIj49L73
         863w==
X-Forwarded-Encrypted: i=1; AL+hErFVxcAV7lFW92EoSLIWNPQYqaND9ruJWUXeiYgo76ZGUoiS/IJpg8vogpakTswMps46bfIL3x4T5/FZSQY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4h+z26FIbqcK6lP7m+D2p+CMGrYs4DYx2gIViKhFwGfcJ2lKm
	L1rcxHM3dVzkNDmZ5O5iYKzmRuVt0GozFQy+8F3PtXCvT83qaxtLH1U3
X-Gm-Gg: AZFdTZenXBmB1F9om13ATqMkvr7GYUXMCnNjdjhQU7RBoFoTmKMHhtwqO6LDb7RaVi6
	Vd2wgQXVYGk78CieRzySzE5Stx0FJ30iVVkU9dh3Rb5qkCvJgX2op7wFoAmbMDgl6mAiEDjOmbp
	UZXAyquXyrP+S0Y5VbYwGjHLLHG2TVP+5dieTqEXmLZIHVAW1FPmUEGQ6QF8DUS97oIZs7v8jZF
	9P+ATISBHfOrYtwimQ9lLIU9OWO9N4y3fARU/7NUCJBLRpjsMBt0tDPO7+YHYHJIJvXvP1G2n+2
	+/EM7qf5+3FIw8HtHMlpb4aV1QjZpi5RaIpffsockkal3n7H/K1jsbtpcbfJrFgr3Jm1SC8tBPV
	ijDL0kYlonKZq+SrjPGDijuIuVVW/S6j1wakeRlonicG2zlvxDRA4mqT55DP3Kevkmna83YHiLc
	hHSbfGBpKR8x0fsQc9HQdPQkgvwVRajpKODrT12a9shVoQ8Kw0VBV9V4WwGLOrMn+CvFpv+wELJ
	hw8N02nPJ3KKfPHM4+VHeAnCQgeg9OAgai3P4BZxDhklNaqbfY5y3wWSzk+li5UQ3qpFRDG0cPV
	wXN2h2hhIm5kgBkB5Du6pFZrqlOqwVinQPssqjmCjPoQYw==
X-Received: by 2002:a05:7300:dc05:b0:38a:c38a:aa84 with SMTP id 5a478bee46e88-38b278e3df9mr38444691eec.24.1798796170160;
        Fri, 01 Jan 2027 01:36:10 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm44949639eec.5.2027.01.01.01.36.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:36:09 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Ye Xiang <xiang.ye@intel.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] HID: intel-ish-hid: disable work items on client removal
Date: Fri,  1 Jan 2027 16:36:03 +0700
Message-Id: <20270101093603.1855656-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

hid_ishtp_cl_probe() allocates client_data with devm_kzalloc_obj(),
allocates hid_ishtp_cl with ishtp_cl_allocate(), and initializes two work
items: client_data->work (queued from hid_ishtp_cl_reset()) and
client_data->resume_work (queued from hid_ishtp_cl_resume()).

hid_ishtp_cl_remove() destroys the HID devices and frees hid_ishtp_cl via
hid_ishtp_cl_deinit() -> ishtp_cl_free(), after which devres frees
client_data, without stopping either work item. If reset or resume work is
pending or executing during device removal or driver unbind,
hid_ishtp_cl_reset_handler() or hid_ishtp_cl_resume_handler() can run
after hid_ishtp_cl and client_data have been freed, leading to a
use-after-free.

Disable both work items synchronously in hid_ishtp_cl_remove() before
tearing down the HID devices and freeing the client so any running work
completes and neither callback can re-queue it during teardown.

Fixes: 0b28cb4bcb17 ("HID: intel-ish-hid: ISH HID client driver")
Fixes: e48bf29cf9d6 ("HID: intel-ish-hid: use async resume function")
Cc: stable@vger.kernel.org
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/hid/intel-ish-hid/ishtp-hid-client.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/hid/intel-ish-hid/ishtp-hid-client.c b/drivers/hid/intel-ish-hid/ishtp-hid-client.c
index 47cc2fb71810..2c8dc7a1ccb5 100644
--- a/drivers/hid/intel-ish-hid/ishtp-hid-client.c
+++ b/drivers/hid/intel-ish-hid/ishtp-hid-client.c
@@ -845,6 +845,8 @@ static void hid_ishtp_cl_remove(struct ishtp_cl_device *cl_device)
 			hid_ishtp_cl);
 
 	dev_dbg(ishtp_device(cl_device), "%s\n", __func__);
+	disable_work_sync(&client_data->work);
+	disable_work_sync(&client_data->resume_work);
 	ishtp_put_device(cl_device);
 	ishtp_hid_remove(client_data);
 	hid_ishtp_cl_deinit(hid_ishtp_cl);
-- 
2.25.1

