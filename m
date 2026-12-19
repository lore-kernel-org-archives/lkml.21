Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797649562;
	b=1mMvLNl3qZgjrMN/GlhuQhWbX4lMyWVG3Hu0WVNigZ2Lk5v/xv2cmCLA930B8dKUDu5N
	 6+GOWhxDdBt6PQhCeBLb2io+/ZSksW7nN18/zGDpbZrY9H8CttzewYN/CfOhUomLPAWks
	 o1u5IQJ0hYNcCADjUwFIyJtfVm9Q8iOviiVIrVsqmhUUk0hux8Vy/7NwgvN8QYnZCEMLx
	 JttHn60JSLXwEzQ+mjOvkm4fJfWtceA6ac2KfZaJjmEr0A/Lw4dQnimNjAEs7N7/uA3Mx
	 49EqMamSajXeWQvflTF0l9nnIF63dyYKz2QuLGv/enBpvVGbxb2eWamPt4HNEMl/3Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797649562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dAy0zAR91CJUCOCHRv5Ps5emh2Zu47M6vThEsq8EUTE=;
	b=u/GlDTFuTNFLVzEjOnLw4osfXTo5ucIKGnMthjvDiswWBZ1kUwZIg7xjklRQGXzvbP5O
	 DAdlFy//erdh/VdvQOtFIdtbzcUPpXcGdlO5zTkuhkPjTv32YZb0EbDNDHnGOCMzVskXv
	 Weno/dEJ/t3B6lIfhC5XaQi0JabpwZHFMbcsnfxgRLVOxpT6q6gPs91U+yomEea3DU2W1
	 8EHrKGdI0/dKfgkFJKGG9RjldoFxPq2RGlp17Ms7vptna+PavLWsP5V08L4Qi4YcMukrU
	 t8xitSpnw12pD75sqFWU0kMSwIFuP1n+SsbZn09Gj3YCG1b8yWMp9fqdWAk7rEZARwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZcAb41y;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD19606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 03:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BD19606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZcAb41y
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b965bdaf18so676552a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:06:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797649561; x=1798254361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dAy0zAR91CJUCOCHRv5Ps5emh2Zu47M6vThEsq8EUTE=;
        b=zZcAb41yhUOl5wsGBJXg49AayzOcgEUif5mFEdYjCZMncog1MGL6mppPLEgZvHQuy8
         esK2TYJJ5Qx9J43Ra81CGUw2J96YM3+jOUC7eu6c9blg4pAWUTb3pNdmlsjNQUTRpJSJ
         7qOsKSraBourIGgOQmyL+oPmVwcQCQxgFEsbVLex+UUt1OmlroRC/K5tvoormHdOBYIN
         Z5Neq9kT5dKoVdsUdbo9D4I+EZTL/cdHmQAqNQKl5mYZiQWj9X52VvmWTiNuzzHOBQJx
         05WZOzWIX9S5SC+fkZh4LxnQq+PekNphW8PhNABn6f7DeiWhAboTA8G+4mLalm1adSos
         kmYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797649561; x=1798254361;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dAy0zAR91CJUCOCHRv5Ps5emh2Zu47M6vThEsq8EUTE=;
        b=nENcAn5eUYuA5KyFPB7wcXuCFJhfpPpaJ4pMYxVlAynbPzPhOM1B/VcLwzZoiyalre
         1iMQjIzQcRATu/92qLYraBCgycIkmEKBkdn/wULAu15Z9SjS/IIHnbEU8xrY9gU8ac4n
         2nrF9n06xlHoPN6wTgqvbz+qVkKPRD8P78xspC/etuc1Fvfwjo8HHqFNvPVaAIpyS+gV
         ncHJLRsy+6IkyhF22dcsrCAf2rKSdbg9NaEONnd3ZJXBlgpaA4V7Bde7s/xgbkbWl51m
         NvXykPCCrg3TpxlYWMA0/brnBuCA7NxKSRiaF4bm1d57QcdlL7+HiwHwuEKmaBkxq4u3
         h31Q==
X-Forwarded-Encrypted: i=1; AL+hErHYbUAUO49oTybBy9d+TmUjL7cNLVhuUXbOFJcJVyohQDMCnOxURCJuD+GSMenVJ5cWxfTDT8EKGYYG7+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFB3QZUvY5yK4qfnbDZ8yVIlRbCbaFEOr6tUbNvDkH8Z9LRZL9t
	LydUkeHSRFqDPEUSpeexQn769zwnmGBFmHbjoKcIYKGqs4nwM3kR3czv
X-Gm-Gg: AZFdTZfb10+ZlR1MmBpdX2hUXxz3wNJusMW87UbuQ0LhOSg8oQwX5Wgr8GlgsY3kJN/
	GsgMFPy8WMf42FPBwMAgrMUEflgnr4gBfTLABvfoTLJLkkiMgoaKKHtIZ3fzajtV0OWAt5WB2Z8
	1TLqQuBRb3Ekwi7Km//E3cda4A0iI3yS9IYrTpUM1rlS+aPEIG+M+aTZXhMAtCVX5HokVe95Usy
	/j1DXi8Th8JFN7XwES9EuhCQ2CDzvTfX/GftUolMCIaK+ZXKW13r4Xau/lp9J+o6ORl/gHE/1hd
	xY5BHzGT8aA4FykUe1KwMxEuA0KS8fkQquSOL78ij9KI3V4VH3R6+5yYoDzlXxvm+CsrTvRukhj
	5QERwte/GNHCnDjz4SsMzo65Yr4dtzDNGsU8hjncpr6UryO4hcoHvtPtCYrqJt++G4WsvF/b8CX
	51gLQSOjXLHkF0QBseT6zVYV0huDiJwtgAKgDMRDyo/cOOr/JkWYcgLtSafl7GrhIm8TCZcwQc4
	dALzjR2LZuVhBnHQTNLskCX/Zd60MCVTFYUOlbmDXAtzCF0Jc002nZgM3vB1jirl6HFtB/qaisT
	YyF5kFjap0ldkGKyY27fB3m2Q5gHQdLu+x53ciL76ZzBsyXMMkOHjH76VmI=
X-Received: by 2002:a17:90b:1d4e:b0:3b9:730d:678c with SMTP id 98e67ed59e1d1-3b9b3a8baa8mr372531a91.20.1797649561357;
        Fri, 18 Dec 2026 19:06:01 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm725157a91.16.2026.12.18.19.05.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:06:01 -0800 (PST)
From: l1za0.sec@gmail.com
To: kbusch@kernel.org,
	axboe@kernel.dk,
	hch@lst.de,
	sagi@grimberg.me
Cc: hare@suse.de,
	dwagner@suse.de,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] nvme: hold transport module during sysfs controller deletion
Date: Sat, 19 Dec 2026 11:05:47 +0800
Message-Id: <20261219030547.3439736-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The sysfs delete_controller operation deletes a controller synchronously
outside nvme_delete_wq. A transport module exit that flushes the deletion
workqueue can therefore finish while the sysfs thread is still executing
transport teardown callbacks.

Pin the controller transport before removing the sysfs attribute and
release it after synchronous deletion completes. If the transport is
already going away, leave the attribute in place and return an error.
Save the module pointer before deleting the controller, which may release
the controller object.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 70fbfc47a392 ("nvme-fc: do not wait in vain when unloading module")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---

diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index 77469214829d..c0b957d1c30b 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -496,12 +496,16 @@
 				size_t count)
 {
 	struct nvme_ctrl *ctrl = dev_get_drvdata(dev);
+	struct module *module = ctrl->ops->module;
 
 	if (!test_bit(NVME_CTRL_STARTED_ONCE, &ctrl->flags))
 		return -EBUSY;
+	if (!try_module_get(module))
+		return -EBUSY;
 
 	if (device_remove_file_self(dev, attr))
 		nvme_delete_ctrl_sync(ctrl);
+	module_put(module);
 	return count;
 }
 static DEVICE_ATTR(delete_controller, S_IWUSR, NULL, nvme_sysfs_delete);
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
