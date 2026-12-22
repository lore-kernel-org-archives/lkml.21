Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961539;
	b=wu9bdJRug/VzFQQCfmrEepLUEncjI7FmepRJDt2Edok1b8vfpRfgQ8Ir2WbFAjFUp3/9
	 xc7JZi44cW5VIicubUIXZzKLjQNBQ9qjXyYqYV41hjEVvJ3rW1HPjm8oaNEshbsjyfIMH
	 fF6V6Dvj/b0xg+c6MEZDaC+7Rd7JR+3LZArKt3M7w9X9zFOE1EVO8XC6sCShRBgk4eYnZ
	 7Kt1XG5j2YMxhczpmCqcM3jUbbmTnff65PQF86wSSX255q9W2PYNCrPxblEgVB4ENqhk/
	 GPmEyMje603hV0idttgV24gyN7NsTMI2jzrVu2DS4ZoOGTUY5m3kDPtxXim5LLa3CGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
	b=Yql2G2w0MkqOp0+gxOrsYarO2NE3jcTsveJSNXmLTbdtfA9WK8ug+NEeXmj+C8vRM5nT
	 GP0c7JOaj47VkTPQnrp0bZscr5kQNGoh4vsdN1bbBGa8jfj6AZgOAI4pKUcbyOAkjac9L
	 i7piVMVmrPHpW0eBrRN20a1V2sVrytqjvlrMd5zeSR+iMTGKv2hQW9YDt15nfR84UU+lm
	 /yzRRsyb060RJP4NuDEoYzYS/CrH/k6DAx91/squUE8ws19g8Nj0bzy2xu0iR9vDaLA1Z
	 04FIvSVY1d+mzYiqA56doUh7U75YsMZ6cW2DddbK5mNqTvmF1UIMmmTx3pRzPu3DLjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6Dx3Xru;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A21F3606A692
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A21F3606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6Dx3Xru
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1425428c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:45:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797961538; x=1798566338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
        b=w6Dx3Xrupwfyd9fX+FtJrl0iaOYNvLldaVuqHasL14BolAxST/RRwl5ZwOow8IrO6i
         hwePRU0Oae7jeJI9NoDTJ5g5XFUcavNONEcGOCaJ8fzAS3Q3er7DnmIYCauNMqnlApuY
         5My42Pp1lBEkR3NsUhpqbqJhXGI1U5V6yOaA8Y/76YMO4b5JEVMfBJ9fEeA35sGm0GQp
         VPxj29ccfQb8JZ/fWAEbTEZ2oBFKr8JkuzuP1rJRsKpsRll474F1K0vKJftMAFxNSwDm
         FIVwIJjMS1st8Fs6Z1OmLGTPfZqozA9C6GWf94WvuIOWtwDQ6YSQtfekGY1ZATATIuEl
         6IXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797961538; x=1798566338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OmBOTO2pudM7rxtGZWjXK1fPSe8MKyVU5mdM9KLwWvg=;
        b=KcwprbMz+O/qC64Ydol5nshcehQksxOmMLxPmJv82Ss2+5iyXupgftEC4FDiBOV3xn
         Ja+TVi9xzeyJ45M1bB+m8cvjxly6B9WTTp46biUjVxdW162LWuTruw7VD+u7IREYZavk
         T6NqUx4KeWsgWM9GSQ2PSxOnxC8pwUSUb9yiU34x55HPeaChOrh+wJNEFuL25uC25h4K
         CnOhD8riDl6c1L7z+sw0R5px4gaoW8sPoxqzaHtl01q9Anxg3nww9JGNrrVztjBnS4VO
         Cp1mangcWIRan/vUVJ4GTdQcWrIWrfL5TcFnRnkgHHlUllJynRJ0r+ujhb3vANoZ1ktc
         FgPg==
X-Forwarded-Encrypted: i=1; AL+hErGBx5sjK41oRD0jXB0bITeK4xRYye3EMXWP5u+pZyi5X9PhxCsk+LQoeQbb9xdcWW+k8fU5Ij6+CzY7X4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoKTAzztyL/1GDLjCf+1YEj5ZFJl4gZ+FRm9KfeSvvpp5xyRIQ
	APrJwAzRmrd7PRFeb4DoF7u2UJ7pF2blS6CdF82vhKprHG7nbcC7H0w/wUR45A==
X-Gm-Gg: AZFdTZfgCB1RLY/55E/Umx7Nz5nBCYTcBdaStYpmorcw3VcxBCpoCy6Ew2XUp//Otoc
	hYaJ3rEbtmYIEfewKFSeFS5xRQl493Pdn9y6VTcEiLCaCD/cl8XbPJ89daxCs80AXvFj9FbeGuV
	NW7wS41sY4SWzvUS0IxiOwm0c5HNYFoh42NQUI34fvhm0PmX39cdWK+3IFjQBGw2JkHDBOMGVTG
	t0XQ/f3H25gE0+iMn8CJ/ZI1oPyp4qGr8OxDDIJhAAfKqFuMLNjNFWmgvbyl2GvznZE8iJ8s3MP
	DwOWKD4s2d8A0s2fx20AbiU5d3aCdoOoVWPUdz5zfnrqerS6GQEotNdPyNrF8OUjjTVGITkO2O+
	4h/s+Ow4ky/Oi6grbx7mKJKSCPPLKJjElZQ3MbNMElWwT3WXf5sSzO2dFefFZHIr1bK75oEy4jA
	v20pSrWgROem/zT/4AULjZCjrpW5l3JLopteoyY/prIubnpiqfubwjHK5X2WZDkCNxfcFiQCEP6
	3iI0Vha9YwnG6Y6lvQWPbDGFroRc2uAjwX4vsbL/po+ZDOMAq6T6DmT6MK/dkDQIpEaFJflyDBK
	Sj9N4kGPzeAP9mK2lIgPNNGnU1VXtw==
X-Received: by 2002:a05:701b:464e:20b0:1bb:388e:31bc with SMTP id a92af1059eb24-1c9b40ec13amr2240634c88.1.1797961537685;
        Tue, 22 Dec 2026 09:45:37 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm33569833c88.9.2026.12.22.09.45.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:45:35 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Jijie Shao <shaojijie@huawei.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	David Yang <mmyangfl@gmail.com>,
	Herbert Valerio Riedel <hvr@gnu.org>,
	Danny Kukawka <danny.kukawka@bisect.de>,
	Mugunthan V N <mugunthanvnm@ti.com>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	linux-kernel@vger.kernel.org (open list),
	Manuel Lauss <manuel.lauss@gmail.com>
Subject: [PATCH net v8 02/12] net: au1000: clear all-multicast mode when restoring hash filtering
Date: Tue, 22 Dec 2026 09:41:23 -0800
Message-ID: <20261222174133.2885567-3-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222174133.2885567-1-f.fainelli@gmail.com>
References: <20261222174133.2885567-1-f.fainelli@gmail.com>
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

MAC_PASS_ALL_MULTI remains set after IFF_ALLMULTI is cleared or the
multicast list shrinks below the filter limit. Clear it when programming
the selective multicast hash so unwanted multicast traffic is filtered
again.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
Reviewed-by: Simon Horman <horms@kernel.org>
---
 drivers/net/ethernet/amd/au1000_eth.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/amd/au1000_eth.c b/drivers/net/ethernet/amd/au1000_eth.c
index cd25248f4e3a..58bc8e1b539d 100644
--- a/drivers/net/ethernet/amd/au1000_eth.c
+++ b/drivers/net/ethernet/amd/au1000_eth.c
@@ -1042,7 +1042,7 @@ static void au1000_multicast_list(struct net_device *dev)
 					(long *)mc_filter);
 		writel(mc_filter[1], &aup->mac->multi_hash_high);
 		writel(mc_filter[0], &aup->mac->multi_hash_low);
-		reg &= ~MAC_PROMISCUOUS;
+		reg &= ~(MAC_PROMISCUOUS | MAC_PASS_ALL_MULTI);
 		reg |= MAC_HASH_MODE;
 	}
 	writel(reg, &aup->mac->control);
-- 
2.53.0

