Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950755;
	b=sPDoD9ZMsOGy2JzTPxR5D2CxLhZmnfCmYbqtwNtHOR8an+i7+Ab6MoR489LqU8cBBNbh
	 T1GOLzFOUr3pBNbIYHTTxlqTKRah/LyKTpaz4APz4ruMEzWMCm/4w6JjUXVIAiPI9AhWM
	 fqx9HLN2W8y7DhgQ46hcQ/Bw5TPj1iZoqfAKuhUhGSaAN3F6/j/H4A7OJGGSWaRvJnDnR
	 hZNVhLzuRGozagnh3p65xyX2iOrAP8ItPC4cwSwsyxJQ372qHs2pFM/ZHFbowT5dvr2Tj
	 JP+rJM8/dGvQToP/dWtgDss10Fiq+G9cRLJbavx0Go3zVKTZ01x+XhR9flDbyD612zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xq+ttbLW1PX1OCIamn7Y1neuZQCe/hdY4PBKIvQnA2I=;
	b=Ylv4jXUSwhSADSHxHlW7NzGmuoJGK9kVzDdNkry/Lk/kNRJEW3sDbRPvAycvgLWnMe92
	 Ena7WSc6S9BuhJw6sFzva8gZMRMKMcAK5N9R2e5xXYsGlV5sEjTGpW1cqd+6IA+W4nBSt
	 a+jsD8tyoYUxFnG6ksXZkApE8H17xsGA+fqjw3sjTOzoz2ipVm+ONBvA5SI89dedyZYhf
	 0B/xwe2A5vxQee5UmLHzAR5Gpglw6NTL3WwUOXA0qUSDGcidWLYntdd+yXdsyZaQUC02G
	 4IjKRnFvBquLM81fm/Qi6U0RTa7aV4ohbMqTpaTqdbCcLooiREtRYkpuOII8t3dHDGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="GwI6/7iS";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A38606A686
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99A38606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GwI6/7iS
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f9938cso89904c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950754; x=1797555554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xq+ttbLW1PX1OCIamn7Y1neuZQCe/hdY4PBKIvQnA2I=;
        b=GwI6/7iSiEOTjayPR5Km/dyY8Z+9cIVqs2FP+oq9D0smuwdcDu84R2Xp1vscjSx0rS
         kBD5tJ+MUP3mmvhQ4nmkRgqqYlep2hhc89rROMgpDFcWlDtmOeRR5bBMwUHqNWICEYVP
         P4UmVEnCbt6mIaE/dm2T6TKQfEyDQf63QboIMZ056wtVYGFSPZxzJ8OLOLuo4Js6AnEm
         +KtvGN5NG4Xnauq2EscBxO+NB2ZWfE9F+bPlSph3dAO/MXbTEBMTsNZV7vqijG8q2MU6
         QUCVxSrhshIHURKFEt3wdK56aioP7L9mhxuy8CB4+lA3CdjZjjURTNPD043pWrUkrv2E
         /C4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950754; x=1797555554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xq+ttbLW1PX1OCIamn7Y1neuZQCe/hdY4PBKIvQnA2I=;
        b=rrptHX27i3cjhBYP7JKNyZrLkZF5tpko7xR+uJEVEKciQfgWCXVQKo6wb/vxheHlxB
         5GBSKAYciGgdsfq0NhKKS61UV4bPyUnDwMQdXpFk8Y56ZFGdWkYq5KEFxoznYSP18AMy
         cXGXS3r6gU+QL+i05OlVRZVvznAs1XicTNznnKA+Cu3TuABIiK/27dIwymKi5Ox9KTJ9
         x235pGWIPwHa+9a9e0dpQvW5vLPxdzz0dBAHGxTAtYJ5Z/IvFrITeGdomUO7i6aG1ksF
         v5qYhtUBQT97bJ4jvLVirxRnEbdVesqvWqF8kEz7jvEHQtF/IDbVLPDFbYbcvSV1nN5i
         YbGw==
X-Forwarded-Encrypted: i=1; AL+hErGV3tOQyLeoF48gqf7JM/FBFfxnT8sdZZXdcLNwG/OcIv//5AsQhp3Red1QmOgjXBNgrAmFlPYuk9oSriQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9I61wmqwb0DRJWbKjJhJiiR+bO5EhvevwKYFc3PaqjaNU2YDeK
	pDBsfHNVoaLAMwEtXfP6M9Kblho9I9u4qONZ2aT4Gc6qjZhC0HcUG45e
X-Gm-Gg: AZFdTZcCyqPeWQJ47fMOaP5uAO5OTqYvvT/tZ61of0dQEFH40s0U1k0fkBk86qMh7T1
	JOP6m+bMoCvsVq7I707oqz7cLKplaHXrngYyrZahkdTDRBPFzcc9AihIKx2UOSzRUIf5Eyj6EAW
	SZaiLUpUzb8eZC9Dem2XlWlTDV952zg5Ovj+EXBsmQWwn7Fz1T5EwYAPPQOWQXad/X6MvuAA/0K
	ysiSHa84IYMxLN2X1yHg56ydr8PNwQ+aK6BWZOvJqxhVatFoPCDqqR5IRngfOTbg3vulVj42HoD
	+T8wYifyRWGWuFT47s3rC9QpGJ/GQqP+uOt3OBPqR0nYNQo81VfRDJ4zoyGxiU/gW+83FR6kKKA
	QJMTVGGNhS/FLWPDNfgkF4Dhxy3be22jm9EhV69LkMoW51sG9hfRbefRYu21kyvUFYH047d2WzX
	Qb1ivemHSg3GHP1OUNPZKPnj1R001ajTYDdSJpgm6YZZ0kLJCfvh1ySh/baXi4bz2/gPdnwqBM/
	+kICVE7BDqY79F11hK0ns+SCZYNgaCAv8gpfXbtIZKP8yc4LARyvH1CWKMJrB02AcvEpo5P/3ug
	nhaF7RasV11O7FxwiJcujD9bXrd2iFE3PJt4iJC2eeUvvBbiGjY8DaijYTHSZDUqMsIT5XSTII+
	clNbnQDaANCDk/UeW467E/jxjysUgD5RxeDrfmi6mqbxxF/EUPc8=
X-Received: by 2002:a05:701b:250d:b0:1b5:23e7:3387 with SMTP id a92af1059eb24-1b614e3302dmr921893c88.19.1796950753858;
        Thu, 10 Dec 2026 16:59:13 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm99542c88.13.2026.12.10.16.59.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:59:13 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: "Pierre-Loup A . Griffais" <pgriffais@valvesoftware.com>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	stable@vger.kernel.org
Subject: [PATCH 3/6] HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend
Date: Thu, 10 Dec 2026 16:59:05 -0800
Message-ID: <20261211005908.1162868-4-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
References: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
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

hid_gos_cfg_suspend() calls disable_delayed_work_sync() on
gos_cfg_setup. That raises the work item's disable count and the driver
never calls enable_delayed_work(), so the count stays non-zero for as
long as the device is bound. The workqueue API documents that any
attempt to queue a work item with a non-zero disable count fails and
returns false, so every later schedule_delayed_work() returns false.

That breaks hid_gos_cfg_reset_resume(). When setup had not finished
before a suspend, the resume path tries to re-queue gos_cfg_setup, gets
false back, logs "Failed to schedule startup delayed work" and fails the
resume with -ENODEV. The configuration interface never registers its
attributes or the RGB LED again.

Cancel the work item instead of disabling it. Teardown in
hid_gos_cfg_remove() keeps disable_delayed_work_sync() because that work
item is never queued again.

Fixes: e69b64d3d75eb10177f75d3d4947e032cb46eeb9 ("HID: hid-lenovo-go-s: Add suspend function and gate access under bool.")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 8363ad726633..890b37b783b2 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1798,7 +1798,7 @@ static int hid_gos_cfg_suspend(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
-	disable_delayed_work_sync(&drvdata->gos_cfg_setup);
+	cancel_delayed_work_sync(&drvdata->gos_cfg_setup);
 
 	return 0;
 }
-- 
2.56.1

