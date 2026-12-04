Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404043;
	b=FM2zKrmCOExlbnf4Omm/7b+8uquMeDn0gP1PTOxvLAk2XDsq2UuCEFq8eSwWqDMBSuX5
	 +jh19aFkZP4/Nk1XOnQSkfUX/R+306Tp+OpVobygHX+XEv40S3gx69kjA4+7rXHOGDEo7
	 36ukugM+eJJraNQVVlirpM2BkNYnD0HNVFpuITH3r7AB2GHJwmUUsA9m30KGqs3moj3Tq
	 tM/SOTSEabo9VXKlLz/CyarHelOfzmV9V59MDpzrhmN+yQA533LUz8t3sIW60z1zVHrja
	 grfLOmqOEhLfV9Uyi9I4fx7PcvQ5rNGv3r3IGoNOXOas8zipobDkXM8jQUrA8QSRpeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8NDA4osxYubQuTRLtiwHmeRgkQHUSEWoi/V/cq8kEt8=;
	b=NTXUgD2e8TUoQnwAjnviNKMnYpSQrck3LbYRGWXVXmbqx6lkMh9VuIU+e2ZEOx1qKZNW
	 9XeLVAX1c4hbQGg6ujJmRHREaHbraZq2ha3eu/9PWss82Xx3s0GxrkqAmYcKhGcCReEtt
	 YusRph4CssPhINvDraiJIuxQQnRglFGqk6Vz2d3oY0g+DIC6KYYeKxsn8IKNmJeAV4QYZ
	 5ks+IAK39eBMnbCwuZ+2AwIQ01wRwppnLTJxqkwpXsCpqYTH0gdQ8ge9wWJJxp2Z+EYD1
	 wdz/Gap9mxqxYyJzRGJksvljBz6OyKzuXzfMJSmiIuJDWGE9nL7tNFfKkt1DPGejItA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDJqXCXZ;
	arc=none smtp.remote-ip=74.125.231.134
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F86606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0F86606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDJqXCXZ
Received: by mail-oo2-f6.google.com with SMTP id 006d021491bc7-6ddeba3e85dso235774eaf.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796404042; x=1797008842; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NDA4osxYubQuTRLtiwHmeRgkQHUSEWoi/V/cq8kEt8=;
        b=eDJqXCXZ28EIcVsHevN+b33Y4JBZraM+ZgWta6ZbQRV61Pcrxus84zCgPleq7AhoDk
         7zA3pPI81obKNtZ7q2vh6mu8NJIy76eCAwDOb9WXgT7aexbilNbC+1e3VIzF1qS52lPp
         hlsLDrYAx01pPp4g8ybgqNeGlYo/mTfsI+MekKBiPx/NIYF7N565vMqlczLLm7TKSDWu
         87iuft9Ctx5IX0ycpSO+dW7KZpRehYm52jX3KQ8nPAr8J+3ACufoWEcVEq+Wgq+ef1KL
         /jG981uI0OQcohSi95bz3QH/ItloeXPy2JwvTGqjo7XvDqF5eXk2rCzuWmRGIOWKQPkK
         q3aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404042; x=1797008842;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NDA4osxYubQuTRLtiwHmeRgkQHUSEWoi/V/cq8kEt8=;
        b=blE+N6q+DkIz7aBCH0uil1H0/Cx9SEyMnx1POfWqvLjmuEHpMZNEw8IQ+Ybmy9uDZk
         xgmWONGlzECMQLdfvUO56he8G5nj+p4+lOKKoWBuAEsibmYaANfv8DupzSv1+lkGSRlG
         ZGUHndW5mkBdbNFwQpqOEokGYJd7UCkDsxq/L6VaF2M33cHj9rgvtkHdzgxzEJ6xU/pz
         721QoMtpxD5DwhfQNXKrYotuWkc0fvWia36AhsdnEnhcHe/SCIZRiXCuonur8kxd6ARe
         cQJCq5UKCr0klf23Sz0fmx69T0RO3+/SPgfkDvhNPjsGu5qzcaQp9b1qmDw+tbnn0Z7m
         FLDA==
X-Forwarded-Encrypted: i=1; AL+hErEU5Nc+LjggPd8QIlqVaUIPiWqpi3xpae+sOl/9alBSq7hAL+XfK6aZpqq+bnkv2AKraACMBR1JQAY2iF8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+i2hRechLrtVmd4WWSMk46UY+HBIhe3P45xw299uRbUwNdmtkr
	1gdqPpIe4NT1Mo77gSMDIxuepqK2LwNtANbuC5JaQt8Q0url44FjEA16
X-Gm-Gg: AZFdTZeCIgLQ1GPhZMBGEx+mQ+Tlh5oNWpWSLNMd8IMd05J+7GzpgIgIsKidx9OYL31
	d2r5lO16ftWeP/MnWRjMHcJ2/Klxi1cFVlt12MK6Ym2k6l/4Zv2NQOauU7BYkbFJIE3Df69ZTmk
	9ch95rLb6DbM29wJOKi/sr/GZI62Xm7Q3qZ7zuRpiK95FREQPIhjnJ9YkNltcN9QiT+TLEjQDVo
	LTEDyOwHEOTAnSBunaQ6TXop3XxO245ykDAxjXBtlx7/nJRpVkYPtHe+0ArLduSInQB9Wxlj3Gs
	bdfVqrgHlgrroJv0mBiy1GmZyzjZfNb9dSfh5SxxMfccU6WJcVFkbX6xyAW7/MznjwZaABd+gxQ
	P55abZhp/1iGf9g2Sxg8Zn9Vcx9p4oK0FstoQiz2KneOj3FpRBqL2hKL5xfnkPwHN4WEkIIe/MU
	vQpeF7tB1Yizpi+nRmmxr/7nYcKV0UR2pot3fNpXSBr80GBXG9w/shDqmdc0RgRfTjovkKZSjSa
	Q8wqTAFFMLnCN5GHPdP9euVURK4xu7KTZpkN800dzeyUEAfQFJohPTFX0EmvTSpRy4B2A9XWXBO
	rCezOuXyz4sqDz7Jz6Oxy4Htl2nD8yAU442gZaiSgg1wWxl08p5kurMZLe5xlA==
X-Received: by 2002:a05:6820:807:b0:71a:f794:49b9 with SMTP id 006d021491bc7-71bf208ef9emr2599380eaf.61.1796404041583;
        Fri, 04 Dec 2026 09:07:21 -0800 (PST)
Received: from fedora (c-76-142-242-58.hsd1.tx.comcast.net. [76.142.242.58])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71beef0747asm3361610eaf.2.2026.12.04.09.07.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:07:21 -0800 (PST)
From: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
To: Dongdong Hao <doubled@leap-io-kernel.com>,
	"Martin K . Petersen" <mkp@kernel.org>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Hannes Reinecke <hare@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
Subject: [PATCH] scsi: leapraid: fix incorrect dev_hdl logging
Date: Fri,  4 Dec 2026 11:06:42 -0600
Message-ID: <20261204170642.290027-1-hmjm081106@gmail.com>
X-Mailer: git-send-email 2.56.1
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

dev_hdl is __le16 but is passed to dev_info() without conversion, so
big-endian systems log the wrong handle. Device operation is not
affected.

Print the local hdl variable instead, which already holds the
converted value.

Fixes: 5597088c9e79 ("scsi: leapraid: Add new SCSI driver")
Signed-off-by: Hezekiah Mogere Joseph Mayaka <hmjm081106@gmail.com>
---
 drivers/scsi/leapraid/leapraid_func.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/leapraid/leapraid_func.c b/drivers/scsi/leapraid/leapraid_func.c
index 573bccf1a4ce..9547f970a756 100644
--- a/drivers/scsi/leapraid/leapraid_func.c
+++ b/drivers/scsi/leapraid/leapraid_func.c
@@ -4886,7 +4886,7 @@ static void leapraid_scan_vol_after_reset(struct leapraid_adapter *adapter)
 			leapraid_sas_volume_add(adapter, &evt_data);
 			dev_info(&adapter->pdev->dev,
 				 "add volume: hdl=0x%04x\n",
-				 vol_p1->dev_hdl);
+				 hdl);
 		}
 	}
 
-- 
2.56.1

