Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908068;
	b=02/tGxfuighfehHUKOLISz00yVvH99AEe46qniC4XZunlmmLTNrTca2LkIbgl3oif3/2
	 2XStyUdSNEQPKkmXtgVmejGuqs8pC0bpTV//jJD2ux/mMBpMOQ99q37P2K8IKooW7KrH7
	 F7dW6g92AJXjTX2Yf4LfzD+5ilZg765v7JEQgOwPnhrNaFihr8AzIwpuNmJ8dHvlajNRd
	 7uH9VfnCFkfhVZ1qRXedVXn51RloHO9YlmWmwyDasVTFUh/momPd9WDQ0R8Y3Yv7Y1xSl
	 MK/v3py1yjkaZnhCx4UWSAFGttff5YyqnTnAn2KQ+ThKFrwvl8hsFFQwHeafk9ufB7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WQ+b4fON4V/HQkLJMpxPaON5+9kYqEQqlSCIqeeNP0k=;
	b=JN2a62HTnKUYHZiSNtOdGXh9sFH9UpJn1oIhX4uqAq7jx8VXr1qPA0XAgSGYfv4Tph7s
	 OfGfwJtDi6cA8EUu1xyt/q/g5TFFClpsEeomws51Q8Qb5Ij7LfzYxStWPHb89dW/JHDXW
	 Ess0sVlB5WdfO/ftLVP+qqBeFdB2AVSamsTB4MAR+3yyXgNGlINHJ42z9rjrk4/EN5MEv
	 ZOmbg1coDcnC7/U+cDEdE3R386ZwVD8HPrPlTxSGpf9akPQtGxOL/Y0ayOPcKJngP47Cj
	 N/XzTsI32P/ssFmvJQRw6Rs9WbvLViji232jmT9o4eRNqIo+hNnpMOdn+bRSxmzEFmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Nl5Y2/5N";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7228606A334
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7228606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nl5Y2/5N
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1749199f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908066; x=1797512866; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WQ+b4fON4V/HQkLJMpxPaON5+9kYqEQqlSCIqeeNP0k=;
        b=Nl5Y2/5N99tfqtJUZV8HKQwyhL+KFkiQCQQ3rFdxXzmVZsY/4C2f9TuZcYCItlUCNy
         VJyIjueqvTjI6Dpdq6Rj8b7OTsbL/rU+gEAEmpUDT6ZLbZTf/Tu2V3oQZClMU9VpDR/w
         u+efyvbMq6S8Wu+0p8XautlR0XkL0FgrAYl/CvcY+1AqFAdXCqdk857qRWjD7SUuUg32
         vly51EkOfpry6z5osT01MryH/jms8uXd3LICLSawhEy1y+jwjgeDVjCJHAhul5M67pCX
         z501w7gOzvyWRlUFZN21C3XEGsgBjt318b8NDdE3xFGtsH7lp37NXYXC/u7qjPHlg1oX
         IL0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908066; x=1797512866;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WQ+b4fON4V/HQkLJMpxPaON5+9kYqEQqlSCIqeeNP0k=;
        b=L7Idv0jzSldc3QC926xq9rRVGSayldW1KnZ7QAy7vzXCuFGyZz6x4HnT3tWuYw1Uav
         lXk4uLkr+w/szH5DV8wfcekKDTrq6Ej15Jc0deo2K1LHn/DviC2yDyy18RGOTkab1ISK
         6h5belgsBSsBpD0qdoRUXELNf6hLLow7m62ClxFLVnwToWJG2n++V14qicX/nN9RGjYZ
         wHPS/cKf90szTQrQ04wD0UnH2ZyFWFegPjUOocc8tSsaS23A6lJNVihCxdimfAh7HFEH
         dtnQ6DGgfA6WvHjOLpeYEAcqKJoueG4ZIRcx7fR0A6Y6llrxM+q67mcN+rY1gYZj4MKt
         uzdQ==
X-Forwarded-Encrypted: i=1; AL+hErGe69PaVXf3dKJfQIpU0ly9CLDRkR3Mx0oyGSdjWhJSBo5mKUjUgcZZhymFgfihwzYTl3QARW9DmwwEwpA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFasf9EqTjR6r2jo/GPkK8z1cRXF5Lgr/sT+ChieP6pT0TIjBT
	jYA6ZSVHe2l7QcvIG3VdZr4puqHPwEdcIFGsoVExh8SAahvUL5Teg3sW
X-Gm-Gg: AZFdTZeA3guVmB06BoeOOdT3x/e12rADHGzBIkCPd2j7HBcEdgh3Q5V69Lb5u+i5/n8
	ozo4RV+YmNkv/QMZQFQSZnFDxjwIhzi7vrqhXlnpDrMNMDrZ3Yy24ISBX4rTQW0p85L7LWL2qqF
	/f4lezzbtwfnqTnyasLnjNh1WA/uZvBzAMzmQvxlmUCscSKBdi9Ip1veCmyFhO6+mcA31eIDvny
	Wgt6OkeDLotWb2qJ1MRAx4HHpI22frVfVWyAOoxvkwbh8MhMjAq4NUNAyIspUec/Lzu17e1th//
	rthwfYD9+zPjDV1TnZcTkenX3H/isY5I5PzcOYrnNCJo+e4WMUlejBJLcxABJukYK87ZKiDfzrv
	ja9J53RMnHSoqlsZKUdMtGH+FgNWht2BY+OSU2u/W7beyC5J6Nv17WBZdUcRhPTwjZErHtMLzDf
	8iikHaRJAXTprPqXEY0B427fbPZYl0A6eN7XDISLwV1TAt/Sc9AD/ltHhcqqEDAOlbX6msR7MLo
	0VX5/HhQeIzMA2btZEI+f3i9P8SBSLUJ/XDUloMd6EL+jWR411/hxDq9MViXSKokagDNg8vFf+V
	uqNB9JpNiSHf+XRGn9WdHNghJ3fGgao+G9+EtNN5ed70q35LgsM=
X-Received: by 2002:a05:6000:2586:b0:4dd:f59c:d5af with SMTP id ffacd0b85a97d-4e04cd878a3mr10126759f8f.48.1796908066001;
        Thu, 10 Dec 2026 05:07:46 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm13035840f8f.43.2026.12.10.05.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:07:45 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/4] ARM: dts: rockchip: Add Luckfox Pico Mini B
Date: Thu, 10 Dec 2026 14:07:42 +0100
Message-ID: <20261210130742.2028484-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208165948.1280063-5-weihong.guan@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com> <20261208165948.1280063-5-weihong.guan@gmail.com>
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

On Tue, Dec 8, 2026 at 16:59, Weihong Guan wrote:
> +			partition@a40000 {
> +				label = "ubi";
> +				reg = <0x00a40000 0x075c0000>;
> +			};

This partition runs to the end of the flash, and that breaks the
second flashing with the Rockchip USB loader (rkdeveloptool in maskrom
mode). The loader reports a flash of 261120 sectors (rkdeveloptool
rfi), that is 0x7f80000 bytes, so it erases and writes the NAND only up
to there and never touches the last four blocks. Linux UBI uses them,
so after the first boot they hold the EC headers of that image. When a
new image is flashed with the loader, the old headers stay there and
UBI refuses to attach:

  ubi0 error: scan_peb: bad image sequence number 2147434259 in PEB 940, expected 1819784919
  ubi0 error: ubi_attach_mtd_dev: failed to attach mtd4, error -22

rkdeveloptool can't read or write those blocks, because the loader
stops at 261120 sectors. Only its block erase reaches them, and every
flashing tool goes through the same loader, so the partition has to
stop before them.

I end it 1 MiB before the end of the flash, which also keeps the two
blocks that are marked bad on my board out of it:

	reg = <0x00a40000 0x074c0000>;

With that layout (on the kernel command line) the board boots from the
SPI NAND with the root on UBIFS, read and write, over several
reflashes. With that change:

Tested-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
