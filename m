Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798205683;
	b=ZrkwLzKF2EKKOes6Jb6RMj72740iyM1JJIpxP98N8fjWpkwyPWA2Cnwj5LLIqUm661tV
	 /htSGt+7zXdAMpudLgb4famFcJLj5S9bWlWUmwmNPSkg059GoI+P0hjFBtL5vTbReY6ZQ
	 n6ULwTRtUVjmRU1+e+wjWVEFfKl5/rgJSYCMRuC7HgPPspmIaJzTZQIG6MlYLIWJXyNAf
	 cW3bB059pZCgIACmsucYDl2Y3eJPTiYhcSzaMWkLb4+YDiCaK3ge6shxC672vn2B1pSPd
	 V+HjOcy0q/dWh8b6NR3lk17ngGNhJBdcDP2Gv+m5gdpYhKei5ShJbw/AGdoc7vSNwuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798205683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f3mi6loGYaT4U7dPD0YLP9W2z8Z8Ki7cSf4HORyr3QY=;
	b=OTfyW8CccxrFAI7tT3M8/10ycOKX5o/CbMiVKSRBdcE4tOpZjzU1v+6W4u4h15+q8JaB
	 uV0g3rHqDcnAkUjIOY2Jw3SIWqxDZbDzRJGW4MUEPlGNEICzE/gqe8tfCIIyOFDZzdfVw
	 LwU/Itwf7OhGdhbxUF6ys3MNrycKQW3Bo6URX3k2i/Y1ahsj5nL72I75PGEDVk1Zo1Yl3
	 CA8i8VCyOXuom8CbmbiiwsDFULvJr1GsT5LFYah2GlUa4y/2AekGau63ljLbtRkq7Sx3p
	 yGZtQ6k1Lzip2Sw1M6w/W+ECx/8AR1MVg2xV99+V+1dckpp+a7jMMC50CPLoSM/Giyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylHuU84T;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8092A606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 13:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8092A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylHuU84T
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab58f2d41so8093942eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 05:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798205682; x=1798810482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f3mi6loGYaT4U7dPD0YLP9W2z8Z8Ki7cSf4HORyr3QY=;
        b=ylHuU84TJBfUlFlBhuHeT/9DbmmKyh5fHGs1+s/6nDttmaysiCh+wl+uo3Pn01a60l
         aLDBIfw7Xp0sIUH0mOezCdAIMKU027/8djSIVtfqu8P741aWfqah8pzt4bViOotJBOMT
         Ah64v/yv2aQus52hsBmYQ0PtKMYM6/RIw99XcnCHZVPnkU0o3tgkEOzsA0Dl/mp2zPtU
         Eu6ZOx3OIusED7zGCXMygnF1Rq5Pp15JCLQ2NB7V3wYgDSIVSU3qMGaFEP11tcdMWIBy
         ohwMJtQQoMG5tIjGbs2jA9W80zJbhHUS9sXpv3CvJDWb1s78K1OyO7Mhfsc3tRR141s6
         ff/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798205682; x=1798810482;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f3mi6loGYaT4U7dPD0YLP9W2z8Z8Ki7cSf4HORyr3QY=;
        b=yTJc3OhuFxDRkAdSKhBI2RXkW+m90IwkVbEElp8PZDcbMw9ytq+fV7lSihh2PHw1oT
         WYWCvqttkdOdTOmTb7vbTqBj/uyR6UH9W8NACTCib7cQbtguirca1YCiijePaJomZLGl
         EX/Totqj77u1a+yBCm8LADKauF5lLpXSTocnioVoDAWLdYW0yhmc/yG157uhpya6RbIX
         AzhvhGX/yGo37Q9O4M93r95EVJwq9Ep5mg7olMoiJG55nJ6q5Jcn6NDFLu+kDTUo+N84
         52klH888Dn3Lk7zvr2E17UYPMC99p9s7DEYHgULN/i6zTZkmr/CQC4u/f2yTWIEsyzvR
         bKXg==
X-Forwarded-Encrypted: i=1; AL+hErHJw5aL6IEbo5QX5to+oOGdOYXUS6xhQFBt60/77xBCsmb5JULlRWbpprRoZIybkyYGLcLHgmqw8/oQveQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhA6hFBcI+/A9d/8oZIoyHkSlQNOjyhgSTC2doG58LGW/ck3UG
	Hwqas+XxGdzJ5p+IiasnAV7M62avm2II1SwG4tx/Ui2q/RWhvMwiKwnT
X-Gm-Gg: AZFdTZeA85MGxSpbXs+C6zyAJNrtozZkUGUKtSa+l1GF8GKsfNBE+j2Xf681btbB6Sr
	hJmm2PkU/9FZJjRUFBO4O+ca2vdGEvUsc6Ba3SbgKOo6kWMHDeQdcu4QFSSZwg0xC6WIV5zJ2kW
	WDh7o5o80tF4ysdoB3BmJj6A1ymnIM7VZyA7PsUxQLFjggTdAVRIY+1D2vm29wyqmmeAuviPEa5
	iXX5IwclE7Nr9YA2dD5k7/y126hjfJyRnIQgaqlEQKn9KAHpGFwlNB+G7/U4+hEqcQRE7xZZSsN
	avj3vL2ZmvbZkiVd+qKzqEeMjPnTNXPUkDdPQV5Odud8vMG8JJrYdFGRygDbc1VJVa7p3ePNDSG
	CWNHtyXBQo6tjTI+59tVS66lf3nL29OYk0qfen+gR24rOw8ErK8+5TC0Ai1k6RIaRpBl/AbAWjm
	uhgrfCUPsJ/Dspf6cqLSHTpzVB6ILqVoaiDVg9KGAPqpyM1N0nzx8tmBIlFrOWj8kIUh1gNTjVI
	gv+DtS+iIAy6GdmRUhQBbTHWu6z8PwQT7UfyhCseJbYcSELzwB+JBvMYVEs7CXJf8g5Px7MdmQu
	MzXHNncUfaeidthirNo0l8tWK2OBR4ibtPGukgwEANbN/A==
X-Received: by 2002:a05:7300:7301:b0:376:203e:7d7b with SMTP id 5a478bee46e88-38b181e9ac6mr15332066eec.2.1798205682425;
        Fri, 25 Dec 2026 05:34:42 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm58089787eec.4.2026.12.25.05.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 05:34:42 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Neal Liu <neal_liu@aspeedtech.com>,
	Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	linux-aspeed@lists.ozlabs.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: gadget: aspeed_udc: cancel wake_work on remove
Date: Fri, 25 Dec 2026 20:34:36 +0700
Message-Id: <20261225133436.1077014-1-congnt264@gmail.com>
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

ast_udc_wakeup() schedules udc->wake_work, which accesses device
registers under udc->lock. ast_udc_remove() frees the IRQ and calls
ast_udc_cleanup() without cancelling wake_work, leaving it able to run
after the clock is disabled and udc is freed.

Cancel udc->wake_work before ast_udc_cleanup() in ast_udc_remove().

Fixes: 055276c13205 ("usb: gadget: add Aspeed ast2600 udc driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/usb/gadget/udc/aspeed_udc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/gadget/udc/aspeed_udc.c b/drivers/usb/gadget/udc/aspeed_udc.c
index cb0da726e45c..dc55bea6ded9 100644
--- a/drivers/usb/gadget/udc/aspeed_udc.c
+++ b/drivers/usb/gadget/udc/aspeed_udc.c
@@ -1473,6 +1473,7 @@ static void ast_udc_remove(struct platform_device *pdev)
 	}
 
 	devm_free_irq(&pdev->dev, udc->irq, udc);
+	cancel_work_sync(&udc->wake_work);
 	ast_udc_cleanup(pdev);
 }
 
-- 
2.25.1

