Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795958737;
	b=JXovsFw1cTUHxWoxXtU7PjZ/Jspm0HNjAFVt9FgnlvPwkFfkATUBMk+ji91K0j9FgwJg
	 9kjfteHDH+qNfNQph5JC9ML3+rtEsG+UHADc6iM9NaC9WE7xVSrVGL9nWn1T67B/FxCM9
	 PRW5HVslJ9/YrkdPZjixiAiA3YN13Up4zU8GxzG1LARkdEYadP4L0AF7/6GKXpJEziCmd
	 ow73EC+q5q1o/DUaKalAa2RD6BphiSiQkFhvus9Na5d4hn4pJ4NR5DDHnRkhAr1C2qTnL
	 F1zFLsbSP0HVoqVqrBrhtYkoYPVgw99JpH3jImOMGESLOjGXwq8DUKWSqx27cH/uXnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FwoFiahUVZcaaX5N5cfSTO7qj0y1qaTyEO+LrGCbO5M=;
	b=b4Xtuv0aNFF636imhRVmNg5C2xJNI3qtuVSStOT4nOCMXYNrKTsiyc4BAJJ8UXoGUJ6A
	 pKt8lZyq8pYSmBTOyZpbGuxpiJmQDoRkjwXfI4OTEVdlqF/Xd6tQh9dLyiAqMQvAgPhqK
	 fOcCZbCn0ui+x5/HA6YlfljVSLnZE7aU+3CcbycAMDf7BHIsHBwM8h3yp8Ldr4Qa8PWGp
	 bHJNR6e5yMui6C4JhfzjOb7GJLh8r+YkT1v3seXBvCdceudwLPaGEgL3KZ+7E+JsVzUp5
	 kZ/Bzbbpbz7sjg62gYfrhCKy/eEs9c/bOMKLwhuTHC0DGgkjaHyQA8VLvAVJ5qe3qzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PA067Sue;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4148C606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4148C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PA067Sue
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8a070781f63so4450538b3a.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:25:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795958736; x=1796563536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FwoFiahUVZcaaX5N5cfSTO7qj0y1qaTyEO+LrGCbO5M=;
        b=PA067SueiLV5jwxq+044nitFoRMcu8TrAhjPpmlHDkKqXII3ilmSPMVsr0G9dDP+3q
         Uk1e05eTFZnaHqADYuD5Q9IOZkJOIqSdm2DNj0rfZM2RXpowsGZAJeZJdAH/NZ+Gg6PQ
         VQHHiBPRH5E8hZeodYN3A/iuTTeq8wJv6lqRsdh8DxjIcOMcm4BjiURXThjyX/wcxQDM
         vAkqp6uMOIVPt1Nrl6HCblejthai+BJ1SOx6jaxkOoY3JBJGfr5WHPCSSdJfed1n2xLq
         GvFk+6KQNj3VT9Hfl99agZIOO5Hf1KqdR7k3JF/xzLDoRFOajIusUKI85+LCu59eC8aQ
         hMxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795958736; x=1796563536;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FwoFiahUVZcaaX5N5cfSTO7qj0y1qaTyEO+LrGCbO5M=;
        b=h4dzIp7hUXeL6Tn1j3tHEo8kda4UgjbjcfEjkTfcIdN5+dr2qdnuB4xdVT6l+asftJ
         aO53HJ5QJB6gcXkUc/m4Y/tVIuSWqCNox0gZmxk4v5bd9DAFIdtn6pE/Fg5qxoMGBzCG
         eXUbNYMrqxy8DBZUuByIf7N/prV25xizMn7lErdQ7HW8MxjgENi+j4Da6fs7E2h5BRmA
         nT67DUTKBVd92kYcgB9ZBew2VZaPcs50bPev/YGj+BSViX8aslUaPcpCB1QpnIZsz1Hi
         HtDuJw2e+DICibr3M7fT7n/bCd66M9bp3bpJSfO1csBeoeSbJFS9xISfu7zSiD5mKaSS
         0xqQ==
X-Forwarded-Encrypted: i=1; AL+hErFw49K8eji9mdBRjAXIBTFRdFIjgDXnmtqCeBXGhghItDRIexp9LkRKYk0/HukfNvY58TaWlRXL6qPjZqg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aIsmgtX2Sko3MbFtaNlxVdROCAOvckfa6A6YKKQbq9kfgWjjJ
	iEQ1bik15g3tpqgWM7Z9oNkBrh85g8/RNNgIQez/D2dF05HFFatNIOBf
X-Gm-Gg: AZFdTZfNSFIJt4hdAPOwOvwrC/fQesaQuYEibQ7ZRvjGu1IIvM14a7a0EmzZndyQWVZ
	0u0XxTtEJfB7pMeE4vU0sWEn+smtFsz82RLpXaKrw85+9rsMT0OZVIBdZC0/hnk7xWWU7XD+YL2
	sezk52534R1iAVFjh6tWN7waJYPQvGwIv4MSlm8zOFMoruLXBSOyZZaeP6TL9M1jmWXrnOc+kHT
	f+yRSr7m3932bQrgV0/JEJ4gaQbSr1fzahNz6+KuF0rrlJHYtd9/4wqNyqCikAcAGmI9fOWsmDk
	mcWWTqqaRNYr90y85pQqqpO3ZMNugI3/0ZI0RTHoKqdqKUBgKnmvMOWz5oxkxkLgBFizsvM1sEz
	vAerdWLlNVeo0FZqPoJtk/37gQUFxN7ETvUgrpNwAAXXkVygNXpwK9ao9aHMqUrS+uYRcXRxNCs
	E/nSqGrAyfExXS2eOLlQLtkLiOvpuVgvny5pO5e1PuZGwc7OVBHKaQlmZsOpXnOq20caw5rzH+G
	3t/t10FoiLmx6j4T5mL4Uz46r1gjza8Vhz67cm+1ZZkFtW4DKq1dfy2GKtpgFNsP5VSU7G3md4a
	Ss9VKyxXu705uHggYDjQbkjAVJnpQznptRMETB/uKJZeNcEioBUiPPo+hMh/6mt6RE8bM58C7+S
	YDYHA3ba8BwmudiLIw9aebmvdeO5FvjxXxl/cWg3PQxuNet9K14hluSljnw==
X-Received: by 2002:a05:6a00:92a6:b0:8c6:71c1:e65e with SMTP id d2e1a72fcca58-8c87c3882f1mr30842211b3a.27.1795958736450;
        Sun, 29 Nov 2026 05:25:36 -0800 (PST)
Received: from ssslab.. (ssslab.skku.edu. [115.145.172.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f571sm15470150b3a.34.2026.11.29.05.25.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:25:36 -0800 (PST)
From: Jaegyun Lee <dreams200260@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Jaegyun Lee <dreams200260@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] usb: gadget: configfs: free ext_prop data on property removal
Date: Sun, 29 Nov 2026 22:25:07 +0900
Message-Id: <20261129132508.387095-1-dreams200260@gmail.com>
X-Mailer: git-send-email 2.34.1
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

ext_prop_data_store() allocates the property value with kmemdup() and
stores it in ext_prop->data (freeing the previous value), but
ext_prop_drop() only frees ext_prop->name:

	list_del(&ext_prop->entry);
	--desc->ext_prop_count;
	kfree(ext_prop->name);

and usb_os_desc_ext_prop_release() frees only the item itself. So every
rmdir of an OS descriptor extended property that has been given a value
leaks that value.

Reproduced by creating an ncm function and repeatedly doing mkdir
functions/ncm.usb0/os_desc/interface.ncm/p, writing type 3 and a value,
and rmdir. kmemleak:

unreferenced object 0xffff88804b79e000 (size 1024):
  comm "bash", pid 9567, jiffies 4294950045
  hex dump (first 32 bytes):
    41 41 41 41 41 41 41 41 41 41 41 41 41 41 41 41  AAAAAAAAAAAAAAAA
    41 41 41 41 41 41 41 41 41 41 41 41 41 41 41 41  AAAAAAAAAAAAAAAA
  backtrace (crc 2fcade99):
    __kmalloc_node_track_caller_noprof+0x4cd/0x880
    kmemdup_noprof+0x2b/0x60
    ext_prop_data_store+0xb4/0x300
    configfs_write_iter+0x307/0x500
    vfs_write+0xc11/0x1140
    ksys_write+0x121/0x240
    do_syscall_64+0x132/0x7c0
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

Free ext_prop->data together with ext_prop->name.

Fixes: 7419485f197c ("usb: gadget: configfs: OS Extended Properties descriptors support")
Cc: stable@vger.kernel.org
Assisted-by: ZCode:GLM-5.4
Signed-off-by: Jaegyun Lee <dreams200260@gmail.com>
---
 drivers/usb/gadget/configfs.c |    1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
index 51df6d1d1487a..46a2f1c6308c1 100644
--- a/drivers/usb/gadget/configfs.c
+++ b/drivers/usb/gadget/configfs.c
@@ -1450,6 +1450,7 @@ static void ext_prop_drop(struct config_group *group, struct config_item *item)
 	list_del(&ext_prop->entry);
 	--desc->ext_prop_count;
 	kfree(ext_prop->name);
+	kfree(ext_prop->data);
 	desc->ext_prop_len -= (ext_prop->name_len + ext_prop->data_len + 14);
 	if (desc->opts_mutex)
 		mutex_unlock(desc->opts_mutex);
