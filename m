Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761232;
	b=H7dB71ccru+XpdwSDWwJcjyl/uR8ykWykIAX88aBC3F1uPMaUGWwxfNwOnoVdnXjEDl0
	 xEhtEhv1L4iA+Hqeqf2LzX1Y0LtXMRHUvPZXWWN+tXs3PJT/ygOs7hsq4r17r672QW+Xw
	 OlfYYCgP3cn3Ubig4xj2qv5UEnFWbX+rfpzOpe+dl2PtVK75bn3yibJBLScncbG+dUYGm
	 VzJMHtwckEODBJ+2F//NlHaiThzOb/OSWyEKcuMUnc+OdX0swsB7ssZ26TD64LPFCkQRe
	 lPum9VQTcoxZWTNqc0Iwm3PWq2bdIAQHw8Tfus4Nw+qKtp6POp3lF2Mayb6agzJcI4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761232;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=wjJUcUpaajrjCaUiyqwPD6iMP+5wYIo5whezXwnQ+18=;
	b=Sm1TFphipjMmtTOTN6dzAkeEwXS1EQiZXHy2qFNgD4bzPNfXboy8+pHXlmJeG/D6wmbh
	 IDrpyWXaI2/UqEbctBoj45UMk5J9Fo9M9nqrowu9B3HYAns4IdQqtNcOwKd1AOGOvBP3r
	 7atIA0ZrOahPehJPflHEMooPsfUaFUFpOn7z2jeyKJUJET2afx5Ey30l3jWkcv2oFax3U
	 /5u+hJP2JFiT7EDAQNg5W50Lw7BFXyt+oO/3RMwZY5+uAPKwHQcn9M2Hsq/43+v6K/9wv
	 kVoa0xyieT0gbxjK/dlO8Aq8KQRZS3CPRgX3etpYCswqG/nNsB5TWG+mrsZkd4wNgPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=NoL2Gz6k;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D139606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D139606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=NoL2Gz6k
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id awkrxVBvcyb4Yb1frxxWsz; Tue, 08 Dec 2026 20:20:31 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id b1frxKgzlkya2b1frx7aVK; Tue, 08 Dec 2026 20:20:31 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b18668f
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=QyXUC8HyAAAA:8
 a=XYAwZIGsAAAA:8 a=14L44FV4XUyITxMYKN8A:9 a=CjuIK1q_8ugA:10
 a=E8ToXWR_bxluHZ7gmE-Z:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=wjJUcUpaajrjCaUiyqwPD6iMP+5wYIo5whezXwnQ+18=; b=NoL2Gz6kEHLMnNx8BFUGZMHq9V
	IUo22U8T8/C4i0VNPGXjnDNoSxvB1g7bc5/1Ren40wvvGGufluLKXvBl7xs9hH44VD90YlVWLetCf
	5ei9gKLKoibn0pNV1d+o+8pCC5wAUtwamGivcHWRy/v4Tu6aHsinXWK+yZDYwY4HuimUuJleHP92Q
	jvEKjt+5slkmZhKqpMY+xmncAx/e5b3n8vYHBYLARGELrl0F5h5wSV/+9xo059wUYmGe8PK6v3VPd
	G7YOxa30l0xJGxp/oUeQD5BU//mysCOKbLD/UrW2CpV04TnQ34Fa+hvZAQEmmywNBpe6cBB7+5IYB
	qeFlqEWA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:51640 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xb1fp-00000002NME-3hLx;
	Wed, 09 Dec 2026 01:50:29 +0530
Date: Tue, 8 Dec 2026 12:20:28 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: Cosmo Chou <chou.cosmo@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: trivial-devices: Add MPS MP9946
Message-ID: <957febef-5f13-4905-ae09-62974328b950@roeck-us.net>
References: <20261208154214.4116969-1-dawid.glazik@linux.intel.com>
 <20261208154214.4116969-2-dawid.glazik@linux.intel.com>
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
In-Reply-To: <20261208154214.4116969-2-dawid.glazik@linux.intel.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xb1fp-00000002NME-3hLx
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:51640
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 1
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfDsGfE830MRSni+JWfVp4pFYWHoj1BJAXr/PL0tukIUgMkpmqLs+8czer+iMozdsIbApVbO7YoNvqq+jb7DjsmIj8cObXpBOBOYw7ooHL4ngU+iwn/QT
 wjPbqYLjoFkVcV5fnOXJogrs6EOVtPcHsKWfTy+9vlybUQ1jtIBM4L1EtIT7MkMclRGqpbmjFxfhz8PeHjaM7M2ZsVFov1cZMe7ef6RaUwkAkS8PzM5+3Muv

On Tue, Dec 08, 2026 at 04:42:13PM +0100, Dawid Glazik wrote:
> Add the Monolithic Power Systems MP9946 single-phase digital step-down
> converter. It is a lower current variant of the MP9945 with the same
> PMBus interface.
> 
> Signed-off-by: Dawid Glazik <dawid.glazik@linux.intel.com>
> Acked-by: Conor Dooley <conor.dooley@microchip.com>

Applied.

Thanks,
Guenter
