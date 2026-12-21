Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856988;
	b=1tOF8E/yYxZC8q506gfScKHA4Xrf5SZLypL4aXPQWtL4NXEoD7ni5iULVMh/8mWvm16y
	 xqz26LPgJC6lmAsNviEQEiGUbc4wXdx+rCgfT10Cu70eTc9zI3J26SaXGvZL3DXYfBbYx
	 2NyUper1oSpFRCTPSe+j5K3EmAtocyjBi5l/SXRo6w1HocKUurdUVQgd/RH5ybR5XO5Ka
	 svDAX3CEa877TrOWdVxxO8bFcuEcA2Yjr8lgxwi2sJYyK9Ci2rgGR1L5czSI4PrpQ/4L+
	 Jz3+yncnzLOwQ5N2qXWiANvL7nmX5Kc+1rCsPf3OYoWPLRVg0z7jduJ8qbLzBNex3sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=C1QBU3OTx8Q9drcn1i7nhWJJJ19YQuaewMQadOU7F6o=;
	b=ccfpXRm0AvuPw9N5g3vgXXXzi9/DjdfyqR7TdgK5j/Reb+MWWWmYAceJrPoHB1mtmm/J
	 nKHIOkNCqUcLmw+lv73MVUy85Xq5WDHWwFVcpvXl146YJJTu6mCk8qmd5BdeIQ/7r6W7o
	 r9DXvWmQKn+cMjnv20FdZETEg5pYrq4rODy2T/bBSZnl6HwthuBoksLN4OoTcVm/uMWnJ
	 nAgwXKKE73y1Tfp2JDS+6dUt49Q1bOHouy0qhFo86NHdkUf6ZEQbnMORUby9MyZ6Hl2VW
	 SJDzAQY2mV2PSjnSEDlXJLFDu3B1oCDu91pPnEpPGicWuzUh1zxU9BXpm76at/icBrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ImTd1dq3;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A07606A33F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5A07606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ImTd1dq3
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso2011708f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797856986; x=1798461786; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C1QBU3OTx8Q9drcn1i7nhWJJJ19YQuaewMQadOU7F6o=;
        b=ImTd1dq3I5wTj1SI0DauhCDFPnXsg+QjvYVl1zMLabFKWRyRLN+p9WMXjiZ7tvxbf3
         01je7fppynhR3Pq63Jh/qir/t7QGg0zjxhXspWmkbaam/euJstpeNRQ3KwSI88uPMhAF
         tAPAp8A/HQcgEpqGKkBqOruAOEwPQXfvhRr2Bq3bDKIPEa4xiT42HWjgN8xXgFdO2kz+
         +YthR2x8+uJRZy+Ov/BkipOvK7BS6gYU9+5Usc5O6veasE+tadtWpYTdNiz/EuwZOloq
         WtEctWBwiyVBe1ZJDN5C1FR4LeijMsDKaEB9JdGsBusyv90KyWVbXBIirhYcx0MpwE7K
         y97A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856986; x=1798461786;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C1QBU3OTx8Q9drcn1i7nhWJJJ19YQuaewMQadOU7F6o=;
        b=oBEaLWJfvO9hCZLDz0JlYrqyYRCUzlvhfS0Ni+rSuwRjpsoAR6o5pfA27o2fIuVgNQ
         3A9/v7JgGO5c7zj1qQ5ll0C7sS95aPH4DnEjNq9kx6L1a8LW7epTDl7BOCEAu4pQfLeQ
         p6NR+83gd7CuyeC3OFuVVoP49c8CHOWg77Z0aLvTkRmZtmnL25QOIHeyXRGwyESRbzMl
         QaypinMnwprybelvYZHe753gr00DKzi5Zhe+HIEHBSHiMUZtBxfP7osRq5AqTfGYHaC0
         iZS210G3nZ41cCk6MymV/ZgMI/6VkiC0QHrtXSCsCz02dYljBoyXtsmu9bYhH30xBpgz
         zwJg==
X-Forwarded-Encrypted: i=1; AL+hErFpCc0x0m2guwwj0xXkGI6G5k2nzDmZsbtd3+dSh83IQwFgYmt+5NLa0y9lnStcTaZ6S3liYJ1cZxnftn0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrFskn55YyCQU4OKE4Ey69oJF2ZEzTdulk5qmhUI7/roiotlMv
	4WY2Jghn1EfxRQfbV22Nh6SMB11YGhG+Ny7Qtmap/SdCapxstGbnUfEyu7YcLj54MFc=
X-Gm-Gg: AZFdTZfhSfSrUSUta3TBniBd0VWcL9xGGyFHDa7qXvNGegkf2+4bCycjq1fUYKv+3Oq
	0g7Su0217lJCxN5opZyNcsDruvbmTeiaExm/MCF/mwlo1eTbbA1D8DXgcDrfg2LZkY0qs3o5IRI
	H84rl3JaqtkQwpcrF3EZ8HTustDXO+mmBIM0Eb+8z2vdz8FSHQfuU+Q0wVr5V2yMwfery+2kqyY
	592uzW4Ox5xkLdYFbqSI/sfIKnLRuy2Xpn/pWSlIGT0DlSeLWFgW/p5sUETOQrrRvIDEOb9e9jq
	FWlNo8eS0OQRKoqHl5FdG5TfOfpz/S4c7qXbU2wpuV06lv1e4ngzhxrWd6EJdKzvNCeQbR/7BMv
	esNoqI1jQw+NdR6MeG2cf4QWIW7Z7+rhTV6XhZWnaRJ1mPgqMXFDDzN7XY+wZsRLqsf00zDUOxF
	gNPvKAaOKBLxPD+gPacqMS3CcppyGDNq7Ag8kTNXPSA0dGzBizmYnSfh8qdiI7Gb6izhghEhLYS
	OGgW3l70VDBthRnu09Ty7G7MtdmfJzkDMrrl44cb3ePEzno8bw36S3m8PftIDOSkt3OzXlrloXY
	8okDjRnRwWh/TC+bw58+wcMe+I7faG/3Pk5AaLdul5kApl6A+Gg9ASBZa76qvw==
X-Received: by 2002:a5d:5849:0:b0:4ef:7165:3d52 with SMTP id ffacd0b85a97d-4ef71653de8mr9983414f8f.2.1797856986243;
        Mon, 21 Dec 2026 04:43:06 -0800 (PST)
Received: from [192.168.0.167] ([64.43.146.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm15995571f8f.44.2026.12.21.04.43.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:43:05 -0800 (PST)
Message-ID: <707e595b-ce25-4751-a591-4833a87d84bc@linaro.org>
Date: Mon, 21 Dec 2026 12:43:04 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/9] arm64: dts: qcom: hawi: Add CCI definitions for Hawi
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
 Suresh Vankadara <svankada@qti.qualcomm.com>,
 Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <Mdtv3yGVJjY3p3pXn48x6R7G7SEPsWpmbzHxZoO8oL4HYqvqZQ-4P_5taIopYcEw3xFza08R8xwhhtuwZQDn0g==@protonmail.internalid>
 <20261215-hawi-maili-camss-dts-v1-2-7ab989575adb@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-2-7ab989575adb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 15/12/2026 12:08, Nihal Kumar Gupta wrote:
> From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> 
> Qualcomm Hawi SoC has three Camera Control Interface (CCI). Each
> controller contains two I2C hosts.
> 
> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
