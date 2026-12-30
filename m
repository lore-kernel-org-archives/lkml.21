Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626392;
	b=g/rZn9BtYlitFC+jm0yyg1GEaXY9JXqYFwn7/rOBjFFGHFptYyl33t0FGJimRU+kgLPy
	 EvAv3iO+lTgl40yciwxC/T47RL9YTFwNg9PF5XGEIQslGiErmvsbx3uIHfUKHMOZbI9GL
	 fXWg4kHg7zlesCW5fEJbqpEwgygVPqxNoi3ER5mCbpqdJ+HXcWxlL6vlG+SOUKlpHMISf
	 AaHv5ePe+vWNfHvGY1rXneljuYsqUVrJyg0uvN5I4bD+azlavTf6pg01YWUeXjbPZVLg1
	 VtkrIg8mYL46Ry3sDMPvsJul2ffy5lGqg06Rcvz0dNd6yfDWNuvqqjQOr10JXCoGCYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626392;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CQH9sYtID7IDTKdPmUwJBwwc9QVcg75RbVM6Df2uQM0=;
	b=ls9JEp9hvZRLTQRIBNDWKXGQunym3Dl93xTRHLlpiF9td0Xpukce2Ib62AL+QfxYkQCs
	 4GzpFiuuv97FIC6f2LUXi614MLTH2hlcrTfAIi8inF+7KcaZd44QjKeNj9PPpNJKaFXHD
	 cYmg1OFtrx3gtW4W54MX2lbejicOlipaza5qFhS5Z1z5cYqXd2cu8gLTpY18k8GsDpKsa
	 50cvxKvDsdSGwnNJXf7VC1t31Z4TQ8GG6mz/aqLLSzQa9vauzfcUbqBJX6nkidd7Id197
	 FNroPnlkpQhAKWc7ONxb+7hK4Cjt0e+AguxvjFKEUWP40p4wjALOcJH/cR8BQe4HcQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IkjKdAvq;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=m4zD1AkJ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42081606A690
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42081606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IkjKdAvq;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=m4zD1AkJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798626391;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CQH9sYtID7IDTKdPmUwJBwwc9QVcg75RbVM6Df2uQM0=;
	b=IkjKdAvq8dmNiNOI+6xOqk8GGhM3zE07BwE7YPtRBSPYFKiForcSeuGzP+0phFA2azrn7+
	RoHDxvA1bxeTOQaEFNGW/TZKhpXXYEfFtXs6GdCzI2Z6n7NQtzREl8rziUbep+/Y9stei2
	vQPehdLnrn2ghWljZONJcVI3tXpRvP8=
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-691-eJaQtP2kMI6oiTTxjbQbUA-1; Wed, 30 Dec 2026 10:26:29 +0000
X-MC-Unique: eJaQtP2kMI6oiTTxjbQbUA-1
X-Mimecast-MFC-AGG-ID: eJaQtP2kMI6oiTTxjbQbUA_1798626388
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c55d3b13b11so681206766b.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798626388; x=1799231188; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CQH9sYtID7IDTKdPmUwJBwwc9QVcg75RbVM6Df2uQM0=;
        b=m4zD1AkJ5vW9WEEUnoAxjIO2xsyddB/bNVhqS2RbFDofrHhQ8FixNegL4Za9EkCv34
         Eb5nvrZWu0/Yl8XzggCDqumERFWDtWwRw8HOboQwDceJcaI//B+1NarmTQTOhP1G2bdR
         CYNeABHj6zJ1kpsL+7s+FoiuR9ExKuZmxFCF6kD5fcyInkRV6XSnL2aD9YP8I/xeUeEz
         KgutRG/DtMG2WdfEQPmQczHizIHLyhFtREkCqPYhDohlbRXbMgq/fY3GYYVDVkWRPRVa
         47L2B3kn3NgOPzspYdvPIGsxf/UFkaHdjH0gR/jKgXh5fF7FQUJF+mb5P3eSRlv8YYVn
         zoaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798626388; x=1799231188;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CQH9sYtID7IDTKdPmUwJBwwc9QVcg75RbVM6Df2uQM0=;
        b=UKtt+xdsVWrGAB3AgkiRfUwTHn8zkpcRFt1Ce1FUOxwblGw2Bl8rvdWRr24/vwdQOp
         +y5LCvMxijlK/q/P4YZG/pOQcUFzi8PBrpYHljtKoiHiPNcTpFFpl2BAKn60abh1lKuc
         DrLSU+gZaa96T55KSYYuJfatYCG0PDx0MLJcnwe/+/SPHbZNF94Tp05eUYMdlrF6vIt7
         vIs1z/lD1GcTmlMvOH5xw5zgk6RGsfToyv7JH85L4L6gvkcFTw/0Mhyj/hWD92/eOA8J
         C+qrjDmap83Gr72CJyh8clnXEdRmxAPeacgqEiF2kRZcV3ZRbUgq7LVritdBCN4dKEdg
         8crQ==
X-Forwarded-Encrypted: i=1; AL+hErFrz76dX6NwqnWYOl9Hj8feBqTRgKb4ktt3tpFzMxt61Kd375/fpKb1ACjLUEzwP9T2Kwp3BwP7Bu6lfFA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsLrcSszvQm8YviYFykFkr1vaLKHlnzanckcBE7Rvkpt27Fzjx
	Rhn9fLO9Yw5Qy/+QOn6YRwTm3Sxx1tpKe14T5slXkQYYc647/xeiMWeJ1bbcaznh+K8+zY+bMN8
	22+vqJugFhhrQsKt8bFu5qI0+/93JRqn35PsguFkWxJJXQLECFkNp2pRSSNbZMLgdRBz/jR3xod
	C6
X-Gm-Gg: AZFdTZf7OPupROllaQ2X+vxreoreQ71OYdeBhTumtxqoJPZPSCSMVCiPPYhmm2EiJlD
	23IJSu8mgCHD5oIFN+MgtpT49ilxo7FSYOpCVdBJdRzMZit9OY2b6Wbd7+g6jAWBG8HfEQNy/xh
	oIJe/VKFCuw37lzKye6572Sw22xmtrFJhmIcx63oXQYajzgtifgtCwAzngcFlfVSz+Vvc0OC9i4
	BqGQZkDpDAR4ZmwxjvqRjyQdHnLur7ixyWb78I3DZSkqtQ7Gymv+Xzj3qt7qodeovjI3kA/1JjV
	xWUQVd887l+xv4BnLm7pxttATJXe+fWxxQUIqTNLnx1ZFRCC9nRIIjYi8jNh9rseyFvmuQyf+Q+
	uVxgtCGfmaajzElV/2rjN6iRQBiBbc6xvJ6K4eroQ3dHlXSdEtVriv4M5nXk3bLrPwE4lS8kd6/
	w/rViQAXCLkPO3zXQQq3y4qG2gHuuDIINgh64lZkhvv3CD8iKwEHLrZ4ueO1CsK+kSs/Ddi0qCO
	MDUWP4/8OuKAM9twI2CcZxq+Ip18RfKqg9tFzrRHC5nQlZK5RSLdg1O/PspT05VYQ==
X-Received: by 2002:a17:907:9443:b0:c59:97a2:809f with SMTP id a640c23a62f3a-c59ea5fedf4mr1520384466b.5.1798626388072;
        Wed, 30 Dec 2026 02:26:28 -0800 (PST)
X-Received: by 2002:a17:907:9443:b0:c59:97a2:809f with SMTP id a640c23a62f3a-c59ea5fedf4mr1520382466b.5.1798626387681;
        Wed, 30 Dec 2026 02:26:27 -0800 (PST)
Received: from [192.168.1.99] ([67.218.234.114])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a44039dsm992021966b.10.2026.12.30.02.26.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 02:26:27 -0800 (PST)
Message-ID: <918fcadf-53c3-4558-945f-4f38d5c26225@redhat.com>
Date: Wed, 30 Dec 2026 11:26:24 +0100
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
Subject: Re: [PATCH 3/5] phy: spacemit: add K3 USB3 Port A PHY driver
To: Inochi Amaoto <inochiama@gmail.com>, Vinod Koul <vkoul@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.spacemit.com>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: Junzhong Pan <junzhong.pan@spacemit.com>,
 Chunyan Zhang <chunyan.zhang@linux.spacemit.com>,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-3-afedf9d632da@redhat.com>
 <azLf3PPkPsRtY9p5@inochi.infowork>
Content-Language: en-GB
From: Iker Pedrosa <ipedrosa@redhat.com>
In-Reply-To: <azLf3PPkPsRtY9p5@inochi.infowork>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 28/12/26 23:17, Inochi Amaoto wrote:
>> +static const struct phy_ops k3_usb3_porta_phy_ops = {
>> +	.init		= k3_usb3_phy_init,
>> +	.exit		= k3_usb3_phy_exit,
>> +	.power_on	= k3_usb3_phy_power_on,
>> +	.power_off	= k3_usb3_phy_power_off,
>> +	.owner		= THIS_MODULE,
>> +};
>> +
> 
> Shall we use k3_pcie_phy_ops in phy-k3-common.c?
> 
> IIRC the type C phy and the normal phy share the same backend

Hi Inochi,

The backend register init sequence is indeed shared—this driver calls
k3_usb3phy_init_port() on both register copies.

The phy_ops themselves cannot be reused directly, though. The common ops
operate on a lane group (one mapped base with lane offsets inside the same
region), whereas Port A has two independent register regions (two reg
entries 0x10000 apart, 0x200 long each). Additionally, the common ops only
implement .init, while Port A also needs .exit and .power_on/.power_off
to manage the power-down override and the LFPS RX filter via registers
the combo driver never touches.

Because of that, the driver keeps its own ops wrapping the shared init
sequence.

-- 
Best regards,
Iker Pedrosa
