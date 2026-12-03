Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339222;
	b=1zahBmS2yAgk0ne7g2TBexxGFQADUHeEbEnnEMlcW92GZPhJqCu/ljEqOQWVz6HY0HVj
	 AE9YGPQq0ktXAyzmmovVNRVECFO6bm5fmLy6ilUsfoiOCnz3B2br82Dy15ICV/8Yki2Ic
	 c0ZCI9446j/+yiXxi36MIoIZzACSJO+j1yH8Vk+LdgnUqx94fZ8xw9dhT2SFtj4h/hurj
	 l1OX7kKOjpV+s7kBjx9ch2jy78th1Fulr+xd2zfJdQ1Xg870q6fdpDxCitdukToF226B+
	 tp6vAsIipMkIVOKwMb1ot88FKujAkBjUEGUthxjgtdDy9RJz5ZtGiaepbqbbOP/hO/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HLRPRsg5LfaHH23qYklqBWofeTdO7ppexaXUy1tyuno=;
	b=QiS093MKRkTiLjvzfbDwiFwYIR5o8QhIFZjyvlIs3IrO0FVBjBjV5pzrtPiH8DwZjRd+
	 ov6crdsX4bwwioVWIsqxiJfBj6VacKQMqwtdWXrpdZjvQwglK/1OFOsVbkj+uv19qt+yG
	 GLCDQgrjLDRI9kkhvhGy9DzDwpGSHNUa5JPnNH4isdoPeq3gheiz9G0eukEQj4a60RVWz
	 vDnBI21E3Kza0QJDl5mV4XRhfsMzarzmNNsXHrRP38QRxCkbORZq/jAo5X2OX1RckVLjV
	 3WzFqQ9oTd2FcuCZ6EAikLza+lwpW0HXzOyjtSSp4fG3mZ5kVGQk9VThf+TpNfIlBCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+7KqqIr;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D334D606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 23:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D334D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+7KqqIr
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso3003845e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 15:07:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796339220; x=1796944020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HLRPRsg5LfaHH23qYklqBWofeTdO7ppexaXUy1tyuno=;
        b=r+7KqqIrP+VZAAQp0bdZPrTAZpdfV8SvRPTD5ONDZkIU+noORo7Y4HZRzxhtkgowFg
         R9mC1f73WCRvlJOHei0Osb2RbmC7JmCsaVxlldjenowZrgvDLMTmICsubY+dz9yxbNGk
         vPiULOFWnIyhY1vC3g656MZsc6sKnHWSfkdNcIQw1mLTLJFMvyJDmDGDbXcUgUgNwF4G
         fX+VwgT84ZPkzQAdlLWclXo7EaFH5TrL4NPBRrrHvT7owemAwSV4rHEkjMWvnkgvGuxY
         RoLXDdU4Jd6CYhc+MOZkeAVmwuoJg9Re0SvSrsi28iWT1SQ5ShrXScdzj6Z7gGWR6hEe
         rKMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796339220; x=1796944020;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HLRPRsg5LfaHH23qYklqBWofeTdO7ppexaXUy1tyuno=;
        b=FpE6ylPWspT06IF0qMc+41/mwWh58/UKcVi+86MMcveqiDY80XxB7VOflwzD4UlppB
         VvIuKONhXLBkC2yehyslhSlNSZlDjNbiA7amI5SsX8tiqmcJaiUqpKS2IUheD1uOKfX2
         BkX/fAQRTDVn03pMbm8Y7/mxV/fO5kSYV3KF9tTkJ+elLfhzbBoruBtGjOHfSo3wvuTB
         t6K88EZTbTEYi3O4m2ws28PEtNdXcZjtFLzX1dVGiFWPXqL7fsNUxvKztEW19iQkfq1K
         B3LbaNTkblPfLDKW1K5B1FWP9EGY904DTsnTlYSw30Nd1ZrfJUrPRy3r14nvOs+/SBG1
         R/3A==
X-Forwarded-Encrypted: i=1; AL+hErE7kLEJzTltFYnLSWD156A23HdMRTazdiNqeJHtGkyyXQJKT4V43rI34VMF1mc3zLrAujeDod1zpNtegX0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DlLtsuMzgB56ZfXphH1E7XKGPKB2pZdWALhtKKG7ca7DxoBZy
	j2y6iw31P3FU5RPirWsu1rmeA0kVKsLuUVW1Ppp3ZAu5UX4VtCBht0Z0
X-Gm-Gg: AZFdTZfJnWT+Fgq+8Y7yuyIcvwzY3hIQb1vyKux2xIDv4zexpFTsjeCO0eYZuc02iI1
	+0nNrppzSIAUChsmC2xzQr4KlKbfpHHB5G5esf1GMtPSaxL8UXEU2pymjY97GBFHnkXY+ePULCy
	Nigq4AUxtZ8K+BUJQGv89YFeBLPtFK8y3c0iNulcnhNREkSULYGorvRo55gkHoN28fhckvweaZW
	J3Fqt+cve7NcH3uPI7pPDbPrIcZ97J3Jovn9lPjqE1dvsEiTMDMB1tyCZ8H7m8fmxIrapIKXa4X
	26izjcnD+PwvagTGj2tyj2U4muigJFp1ZDoMGtvGpjjmVe90BkjKalD//kYe9UcNsnX9ebmXIF6
	A664jqUZaHSnZkuvRKLhS9t2BN2EEsR4r9LGZaHrA6IWW8zx3p2iZvSSEvdMxQSX52VNyN0+zXK
	A3RmGQiUUawuFmRL+4VG/J6EqjD+KC4gJsECr3x6GRdVLTqwMxwkPcoglFdE2LJd5ceg2xg2F9+
	UWnzl6G321CPbIfLkTFXNkZRlKATN0bi6Rb7u8mrJ75+9iJy0pNZVh7CyXxedSTwQcaEQY33R/5
	KdnPORh8vaR39pNAzdMh3kC4fTeaBd4eM2NXZYoIvo6N/tWeOo3ZKs66u6Qc34yxImWUgzMRTMc
	=
X-Received: by 2002:a05:600c:a02:b0:4bb:76d6:1f5d with SMTP id 5b1f17b1804b1-4bbeb6ec6a7mr2721915e9.2.1796339220170;
        Thu, 03 Dec 2026 15:07:00 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fc7sm1882851f8f.57.2026.12.03.15.06.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:06:59 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to mdss_mdp
Date: Fri,  4 Dec 2026 02:06:57 +0300
Message-ID: <20261203230657.484573-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179633666754.709212.4451234231315578019.b4-ty@b4>
References: <20261128235912.978710-1-vlwwwwww@gmail.com> <179633666754.709212.4451234231315578019.b4-ty@b4>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 04:24:30PM -0600, Bjorn Andersson wrote:
> Applied, thanks!
>
> [1/1] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to mdss_mdp
>       commit: 4b8b733f3b2d999cd5f90d817c11f33725796a8a

Hi Bjorn,

Please drop this commit for now -- Stephan raised a valid concern
earlier in this thread.

I re-tested on SM-A300F without mdp0-mem and couldn't reproduce the
underruns, so the original issue was most likely fixed by another change
we made around the same time. Looking at other msm89xx platforms, none
of them wire up a single consumer on its own either.

As Stephan pointed out, adding just mdp0-mem without the remaining
consumers and sync_state() doesn't help and only complicates DT ABI, so
it makes sense to hold off on this until full interconnect support is
ready for msm8916.

Sorry for the noise!

Thanks,
Vladimir
