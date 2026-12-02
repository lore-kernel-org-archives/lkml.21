Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228249;
	b=rKsVbJUglPnUPVnV3ekKa25LOn9BgfAN2xbdVUMURByR8hazFCbibMkeDDZkEzPToyFD
	 lRgOZsP+wgWwhgQbGUtOv9GAd+2YFqMayEvBmXyVuluIOPiFEP5brqiFC18+g0bybq0Yb
	 7ShKmjlyznnbdh8U5MS+USY0/HxsK1VWuQGM81Oe3tCfQaZ3MZ+dmXl5px8gwQ5Em/mgG
	 lR6j6jHG0Qx8BsvjsWoBQvXnSnQcLdN5BArzPwZf0H0aO3ztIQ9Wc5sAZ/n6YTYZGdi+4
	 /+9HTwnf9WllQxFutMJcPe/i6gsbQdkGH/lrbc1XKCDAFuOCwi2pP4GwWhpLmrUJIZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228249;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UkBHQe5e+9AqZSZTX9kaPMSiFYKL4ot4tpBLkZ6peqo=;
	b=NarBLMb1l3GAhxiwsl1fF3JGKfvV/huDk3n0fKnoKf6nO/qlBp4HB4LsmcXfXOaFBJ6n
	 G85YcdkUjMO4pICvjOJ3UGncNB2j47x6HiukpLEGWsA+MZI8FikhTvw0mqgTvzjLE0JPH
	 J7FSWun+AotePxHDp3/OiCJYF5c3RL/M3ZtdBU4oxJcsLgEGBwdhOHewoHdogXTmz2HZf
	 ACvAq0AErnHPultIz4NGrKRCC9dkes7uxmo20Nsq5qbMXMEBZJQLsjbohft0vRTbhx4G2
	 eAwltv5Rphabm1urE4pWYkqMhtkPG6EAHe2XVRQw1YmiyTQJDOt209jvP8KQp0JrL3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLxgHRaW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 15C78606A323;
	Wed,  2 Dec 2026 16:17:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLxgHRaW
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 0FC071F000C1;
	Wed,  2 Dec 2026 16:17:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796228248;
	bh=UkBHQe5e+9AqZSZTX9kaPMSiFYKL4ot4tpBLkZ6peqo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jLxgHRaW9X+n10eGUqMhcLkkSqnBz+6Iu6H18O1lK0gjySm3C7Zjrokh0GuoMgN47
	 66SqyGFEZQx+INALGkdfbCN/jhqdQed+BG7cfNmLb0GOuShZdDypysbIEuO82KYZn9
	 wLv0nmmiTbA1dzzlYRMEDCvVOecviB152rMQWqYSajXsQj3RjsmPIOqhM0BKVMEoZF
	 1sZaPP3PIsJbsZL3pea+hrg8oT4c65pnOub+mIFqfSlpKxhLNNClsA3juZKEjK6kKQ
	 1ZmuxBfYFsgWBT3s1l0On54eKT7yxoPGKSPpxbmElKGWze/OBniy+Vs48x2PxadiN1
	 H0d1HBPe+fA7A==
Date: Wed, 2 Dec 2026 17:17:24 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Yadu M G <yadu.mg@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 6/6] arm64: dts: qcom: add devicetree for the Seca
 Ride Embedded board
Message-ID: <kvuzwu3ww46q4ukyawhmq5gm4jas2jmedbq3r662fc32xtchys@azaupfqinzjt>
References: <20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com>
 <20261202-seca-base-dts-v2-6-43d1951f68e7@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-seca-base-dts-v2-6-43d1951f68e7@oss.qualcomm.com>

On Wed, Dec 02, 2026 at 04:27:27PM +0100, Bartosz Golaszewski wrote:
> Add the initial device tree for the Seca Ride Embedded board, the
> non-SCMI variant of the Seca Automotive Ride board.
> 
> Enable the debug UART, UFS storage and describe the board regulators
> supplied by the on-board PMICs.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Please disregard this one, I sent it too early without the change
converting the fixed regulators to real RPMh rails. I need to rework
this one.

Thanks,
Bartosz
