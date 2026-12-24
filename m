Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085656;
	b=DQ+3+fPyao0mjJT8OYP2CTes4cS53TX9ugeiYLMmIM9G8AJqqu67o5+kk7pywniqBSj8
	 XZ0qsG3ewRkI3/XyXqP2Gq6L3KEyT8aYeoemZ/8MBwncTAfdYzKzryxgYVdw0dvAoQaFL
	 pbQ+qljGcuYwOLmnaaUEW6BMNStu9XGK9zib4KZo/AOLFTPreJVqMvwONMsc57bfXSpmx
	 SPiCU43wAU8yVOoqdZMd6kH2g4x8Udg/xJhnAA+0wZl6qYyRNB4vmDO5iXLO4MTVvwELJ
	 27Cb3vXCJlRaXw+TdiyKbHAJMX9LLMLjNKfLj9baZS1rwlSiiJjZ5+vXVEc0O9K0ZfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rgSy1OaKyPmQCpC81oiuP9pgV+oWmuRS8Lz+TUhMALE=;
	b=nPMG2DsznDQhZuvMWEH8zTrHUVcrO5ENB8rwPQXZQDDLQs5kLrc+rrdxRulc8NYovpTm
	 c4TPaZ8vHjof6wtDEUo1LE2p/DXLrt5NUka9Nzt79d+8IF26L/e/lartqCEzyUyRcbKB2
	 krcgOcqJfL33nCuZxVvEpdVY1ynif78rqTZoybi+UZD15Xc4ZOC6PImz67xRZ+QqxTRy3
	 A1asPhOJoV76vH6ob8qFuAB3+LH/bhI74TeLtBH6Pk0fLHT6gRNPIUTFr0pYuW5FXvrwd
	 rZi/isC5dw3VUQuWBWUPF3o0WnjtLa0vVfYO2KhEuUA5XP+UihDfBRgkarJCPs8AkWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=dQCIPK5q;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76809606A33E
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76809606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=dQCIPK5q
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38d01d7e090so1771969eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:14:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085656; x=1798690456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgSy1OaKyPmQCpC81oiuP9pgV+oWmuRS8Lz+TUhMALE=;
        b=dQCIPK5qsWIIrqLx7N9ZNZFpIoVIU8hn4TdN8xWJ8pOnJFAk6mTe/fTqcn5hyq0LBx
         DvtgcR7kPx79aOuPJxYpMdKF/Fen2sK3vBXdKRdrL1stZw4s32GCtEJHum1mJsWh7RqG
         RjnrHHc7AnmQ/3Jjf6+EfRuIFO5YrCma0DGEvxZsx0hgJgkfUzOPcjURfPQUMLB91/UZ
         ZEi9JucfDM6/k+5fLKRvMhmpbLuLKtjuqf5rPHxxVI65saM9frdXvJXB31MoSM4uZ8LA
         6S8iOBVOSVBFAP2/yITBtn4yIEriqA07wwiznk1FRa7L/YiPSCEoZikF2+bAPInClmQo
         nwVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085656; x=1798690456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rgSy1OaKyPmQCpC81oiuP9pgV+oWmuRS8Lz+TUhMALE=;
        b=e97UhGm3n+qw1a1VUzVketIw+3PfG4Gu7Y9KopXLJQxWxthCcKXSCi4qLp6XE7n2G/
         z2fxREf5mERa1jVcQKVbcvhgSNoiYbqn22xP0cIvpTeW6EpopKg/w4TBb5gc9vsffTuv
         uBoyPNPTbqCcpT95jR2ecAR2R38m2ak+A30JII+ZSK7fJF58YZLb+8Ex548qewCcA85Y
         5xzjMkH0CxM2tVc1hgh1RQpvJ/lWKxe+66SwxRsjilZ6IniJxiHxCmMHaDrSzZJADlXz
         uZsndo8u42qMdZT1JhBHqJFT44iZgaaqFmcXp1YyO/9/W4LELdO9sGX5mApEFJa33G+k
         Z21Q==
X-Forwarded-Encrypted: i=1; AL+hErGi/hzK5nu9t9aKK2wAQWlVULeQD4accyGLQbyjZzZ7CEFoZF1/mfywRCA//XuvHIif7jdVa3g4TVC60ms=@vger.kernel.org
X-Gm-Message-State: AB4q+uFX/lEYaNhBYJu5cwYLWDwBv6i2IO4lxHYfIWz2rXmIUEnb4UQf
	TpW+t2mDTNKhKdMbn3xRsSqYO1AYwE5oeKdcKaQXqIHtbzM7a7nzdZ6bczJx7Rz0ugU=
X-Gm-Gg: AZFdTZd4x3xRkHxauKGYD5T2IooHH9UtYmc0qC45KXjdFWfVnReq7Zl4wR3DMWfGHW+
	sznRQoCWpldCd4YHZzSauA5WSon23GPdqvt7nF+8bVIuKkwUMtkrm90fbTm95CeBqPkt1eVAOb+
	or9k7WVLcw6OE5yvrnkZ1/dwJ7G2ho27aRTrbO3vpNEXdGO205kAw6NXmaJ9LzZkqktsKeUGCch
	Oqpar0oNNnk93tsoH2+v33/rHk9XvMy9Tus2JOObbFP5VRRit4qf4MvVLpwLMKhjWmmaU0gfBGB
	t9CIKcFoHyz13dM2hIdENfNskbF50flm6LIe0qDPyAj4vrwqt4yHZAVIfhe8zQ/NV7loRVBevLN
	BOqACbVVyopLjgJZWbcjStoeg8UnZf7WQfz7d1pkl1nlSs6TFGv7TY7stdzPFJdnbYN6TfszLhv
	zca1eW/qmx0ODLgP4HTjiv3tJA5pBOrKEigC05o8ctEZXS7uJHU8CrpGpqqlAnlNa7gqDCuR9yT
	B8Z6EE+/AFRmO7uWxbqPFhrah+auOOXCsKYn6lB9GygDP8capzRC8ns2Sf0bnpDXuBig0MWovt6
	XGkgeWp4U9eIik/Cc4J0Ek1m2jkpOOvuTBcbzr7y3aQix5xlkCvhsVLUttnAfCR+XUFEbU6f76Z
	BnogZ
X-Received: by 2002:a05:7301:d185:b0:38d:e85:e413 with SMTP id 5a478bee46e88-38d0e85e6bamr4708427eec.3.1798085655347;
        Wed, 23 Dec 2026 20:14:15 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:15 -0800 (PST)
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Dhaval Giani <dgiani@purestorage.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Mohamed Khalfella <mkhalfella@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Hannes Reinecke <hare@suse.de>
Subject: [PATCH v8 02/17] nvmet/debugfs: Export controller CIU and CIRN via debugfs
Date: Wed, 23 Dec 2026 21:12:49 -0700
Message-ID: <20261224041350.4091690-3-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224041350.4091690-1-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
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

Export ctrl->ciu and ctrl->cirn as debugfs files under controller
debugfs directory. The values are useful in matching host controller
with the corresponding target controller.

While tools like nvme-cli can parse and dump these values during normal
operation via identify commands, having these attributes exported in
debugfs is essential when a controller is stuck in a state where it
cannot process standard admin commands. Exposing these values directly
ensures administrators and diagnostic scripts can always retrieve CIU
and CIRN for manual Cross-Controller Reset (CCR) operations or path
correlations.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Hannes Reinecke <hare@suse.de>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
Reviewed-by: Daniel Wagner <dwagner@suse.de>
---
 drivers/nvme/target/debugfs.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/nvme/target/debugfs.c b/drivers/nvme/target/debugfs.c
index e85fe1d4c9f8..221fa81e124f 100644
--- a/drivers/nvme/target/debugfs.c
+++ b/drivers/nvme/target/debugfs.c
@@ -153,6 +153,24 @@ static int nvmet_ctrl_tls_concat_show(struct seq_file *m, void *p)
 NVMET_DEBUGFS_ATTR(nvmet_ctrl_tls_concat);
 #endif
 
+static int nvmet_ctrl_instance_ciu_show(struct seq_file *m, void *p)
+{
+	struct nvmet_ctrl *ctrl = m->private;
+
+	seq_printf(m, "%02x\n", ctrl->ciu);
+	return 0;
+}
+NVMET_DEBUGFS_ATTR(nvmet_ctrl_instance_ciu);
+
+static int nvmet_ctrl_instance_cirn_show(struct seq_file *m, void *p)
+{
+	struct nvmet_ctrl *ctrl = m->private;
+
+	seq_printf(m, "%016llx\n", ctrl->cirn);
+	return 0;
+}
+NVMET_DEBUGFS_ATTR(nvmet_ctrl_instance_cirn);
+
 static const char *const nvmet_pr_type_names[] = {
 	[NVME_PR_WRITE_EXCLUSIVE]		= "write_exclusive",
 	[NVME_PR_EXCLUSIVE_ACCESS]		= "exclusive_access",
@@ -287,6 +305,10 @@ int nvmet_debugfs_ctrl_setup(struct nvmet_ctrl *ctrl)
 	debugfs_create_file("tls_key", S_IRUSR, ctrl->debugfs_dir, ctrl,
 			    &nvmet_ctrl_tls_key_fops);
 #endif
+	debugfs_create_file("ciu", S_IRUSR, ctrl->debugfs_dir, ctrl,
+			    &nvmet_ctrl_instance_ciu_fops);
+	debugfs_create_file("cirn", S_IRUSR, ctrl->debugfs_dir, ctrl,
+			    &nvmet_ctrl_instance_cirn_fops);
 	return 0;
 }
 
-- 
2.56.1

