Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243306;
	b=1V9eHdDDqele0FvJsshIJs8WUWNb+lGUp8CL6DKbN/IvYoVNvuRx+lHiYAtDk5gzlLd7
	 8RPu7BWsTroLHP4C7xge0b0xCfz06y8CqwNxjZbqQyn9WZNnXtF9oj0CsGM5EP8CTFSfT
	 SKdFNjMcuVysNp9SHKNKMt+/llUOZHF2Skp/rW8WvbeEbkkk8sG2WmgPtFWusRHRwKmdJ
	 aFo9gRt53h01bMp0ddvSM8iXeNbv4pUy3KYnDCsJEpfQQV7tkxAB8Whek++Gu32A2iaZl
	 CXCGlwI2o3mbMTZCvpHcMK9Ysa1jdmTTBphJ3Mg2EkcU2wmE2AuE1ILRn+LNcn//bEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=NXp5iOjvWxTu9A26llM8XjZCOIjdGPOlFLLLonSP5Y4=;
	b=VebXrEzugEzeCnOhwFKIdT+6H/grutDpbfzDwDwc6Gb+3jM0m1J3TUpjnh0ssrDSfnxn
	 evO21oQl2Ly0Y3a8oFtOiIGfMD9T11Dwq4KOlzohFm4sQw6ck5JuLpfgvxXbOrnuDY3r0
	 pqAGke61QuYsKTwpaFssngDlvukb+zxHG5VLH0DK5SyDlqklCCPJuPfMgz2Ps2mbB+GDq
	 sHYcaHhAa0K8pVCHdZhPgbmb2h4T0BfaUUjL0xUJhHpxdM6JzU+PXb0Imf+N7yWwta7W9
	 rpxWqva5BTisVAianyDJ7VcUYGzGKXPIJrwTb2k/ZCPnOhuXeVr6Moha72YK9IxCAcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mrgZ1iC4;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA05606A692
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA05606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mrgZ1iC4
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-84a248254f4so1384199a34.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243305; x=1797848105; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXp5iOjvWxTu9A26llM8XjZCOIjdGPOlFLLLonSP5Y4=;
        b=mrgZ1iC4eG+jdqetlzKn48BZ0KA484yGfo3IiXdxftITP2Hi1PbJtM2LbieIk4MqHJ
         sDOYQgTqkIRKKrRCTwvmOI0dId7jrZtUtW0lULvGqKd+i4afG2Q5Ixtt1DLihuyKI0qE
         Jei0lG9MRUTUmyJJn7TiRfmkLJsP+26WRZBEbDi30jkTOc/iFYvO4Zouy4WGKXf4K0f1
         TwPN+x+y2SfB4tsxux0PHfUbMwHt5RBBXUm/KKEdaQRZo3/XcPUxEapK5SVWhIHQ5gL/
         r/hGbPVpsdZQzoBysR7Qupif2hAIv0jUOL1LXtqMpgYBtsJw56AgqzdwNNoy99bdOgsO
         AcFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243305; x=1797848105;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NXp5iOjvWxTu9A26llM8XjZCOIjdGPOlFLLLonSP5Y4=;
        b=FlitNJ8czFs3Vwcj9j72R3gWb9mcdGRbj3Lbw77ekWhFDxhJmsGiMx7G7bSPe1kL47
         68lvOp+UQeD+AqVQolsIEm06IbenD0dClmBqmdXCziy7wGpe1dCHIUFhBLZAHp3wcJXU
         iKLki1YSkaYO5Cyc3YzKE5upQWCrA0ZS+LthJUhYJR7aWoeSm8d5hzQTTnqCTFQew3re
         fHl+DW6e2sp0fLrnjxUHc2t37JNyiM1yeNmAGnE+kK7TLmqyeM3wznFACPkYVFptAntO
         WmgvyGeYS/VEX+ZfjbGxtWhdv0bQqTPUD3XoBgUsCKpPWEqcFTePeJ2fKksvxwwoj/XP
         9xfw==
X-Forwarded-Encrypted: i=1; AL+hErGIyrEGLu7st06vWOmD6FoLTYya8HE9t6kPra8DZDWb0Qv1SljjGvAk28i1eln90dHPjQtskJp0ZO3JiJo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+u1Cy0AEsT21mEiDWEtkxWI8ITyRTvmhvvnKoAnRgwczHUBsD1
	wWevOa3aria/3ZNZFdh0MpdNSV/fPJkJ23HChnw3dFlX6RugHB0FMkCc
X-Gm-Gg: AZFdTZfsZ2L982Evd4egiWLzNICgODK9bxezb/XfxVeStcjgFjX7j1cBBoeHIM09lSj
	C7G9N9g5UASpqw1qkKzAyMpuBlfv9Pd1NrpoDjXwvJYoW5Mt0qXcgQctlfMruISKd7Gb7SvTFsq
	qEScVTKEZU65q/iN5Sr/V41ZEi0pDxgC94LnxNSgYX9dsc9eK/XTmhBPoeFrIsnlW3KJKZFgI03
	ZWLPCJC6ENGSQqP0etxkrPm5q/EpvImm12O5mphbCow2MxVnfa67ttXG0Q5HeV1l2DC74U2IzTk
	LCpkA2q1BwUmh6HyXyZH95vCGWSO6G+bLsjZE7TxuhYo+9GpaX8Wp8AG8l3ziUjRG35Dolf/k+I
	RhW+qnN1N2B1sumktPE0CTPHCeO0md9AUEl/2+UtA5w0b6Dg+zZU61gMfzFkzXw0wmXKRqhgj/c
	VIPb89JH7r11l57J5i7Qm+63RlWjEw7nUWXR1aGD7O1XoS91RYb0KugtHfuVIUhr3wWQl3ljCRB
	HBNYifiLq9PRPqqoQ/qIRFzbH4OyX9UzxaWhTYFqKDvHpjlevcR4Zk2sV9LCbVuyNNRUxJG2B3K
	udAAtFQ4dMR0xkL/V+vfRhm0L7LNvq7ufmLv8rVFhvE3v/fRrlauvn9YM7kRxjYD47uphO+n3Od
	/SXswoMZ0jfNWLpCnWhv8PKn06JbngdqlzVCAOcbx+uu1uydpQFZKrRcrHLN+JHAwj44j2Feu8N
	IkcwtSrPSosniVDDQB/dcEPvBc0PXbEhD6YHIXflDgDOb8juT/8460V4OnCrWjSaPmcu9u9dB8o
	NcV8aAkxvMcTl6WduZiUTZX
X-Received: by 2002:a05:6830:82f5:b0:863:43a6:24e7 with SMTP id 46e09a7af769-8646f77066bmr8603081a34.23.1797243304796;
        Mon, 14 Dec 2026 02:15:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm4999495a34.11.2026.12.14.02.15.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:15:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 03:14:54 -0700
Subject: [PATCH v6 7/7] nvmem: u-boot-env: propagate cell registration
 errors
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-submit-nvmem-provider-lifetime-v1-v6-7-6d0b64fc971f@gmail.com>
References: <20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com>
In-Reply-To: <20261214-submit-nvmem-provider-lifetime-v1-v6-0-6d0b64fc971f@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Khouloud Touil <ktouil@baylibre.com>, Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, 
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev

When registration of an environment variable fails, the parser reports
success with an incomplete set of cells. It also leaves the OF node
reference for the rejected cell unclaimed.

Return the error and release that node. The layout core now removes
cells added earlier in a failed probe; the legacy provider already
unregisters its managed NVMEM device when its probe fails.

Fixes: 7c8979b42b1a ("nvmem: u-boot-env: use nvmem_add_one_cell() nvmem subsystem helper")
Cc: <stable+noautosel@kernel.org> # needs preceding layout-cell cleanup patches
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/nvmem/layouts/u-boot-env.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/layouts/u-boot-env.c b/drivers/nvmem/layouts/u-boot-env.c
index f1fb206846ff..96be020f0fbf 100644
--- a/drivers/nvmem/layouts/u-boot-env.c
+++ b/drivers/nvmem/layouts/u-boot-env.c
@@ -55,6 +55,7 @@ static int u_boot_env_parse_cells(struct device *dev, struct nvmem_device *nvmem
 {
 	char *data = buf + data_offset;
 	char *var, *value, *eq;
+	int ret;
 
 	for (var = data;
 	     var < data + data_len && *var;
@@ -80,9 +81,13 @@ static int u_boot_env_parse_cells(struct device *dev, struct nvmem_device *nvmem
 		}
 
 		if (layout)
-			nvmem_layout_add_cell(layout, &info);
+			ret = nvmem_layout_add_cell(layout, &info);
 		else
-			nvmem_add_one_cell(nvmem, &info);
+			ret = nvmem_add_one_cell(nvmem, &info);
+		if (ret) {
+			of_node_put(info.np);
+			return ret;
+		}
 	}
 
 	return 0;

-- 
2.53.0

