Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182291;
	b=N21KvmqsOawS3JD/hjac0XB3cVMahsutoYCicgLXd0Xj1uz5cid3uJjRgcGOkCd21VxI
	 I8Zk8t/oKpD5xY3ZwTwgvwq1w109Rfwjt4gnVNLYdrISRs569umhkkY3SXWAfthE/nxAL
	 VhAsyrn1Bvh1BUQ4BQryNDnkLja0MHZtR2s57nNs/eBXXeNCZ8b4qeE9CA6OZzvfY2G77
	 aPq7QRFUYkz4+XnDe9xc/Wk4RVIA8WEpv1qpFbdBCoVJi6vDadsMGukmkMzTq+jHJHDvh
	 SOlwBtk6NYmvU2PwqDhknDvQ++nxx4PrBL89DlI60Aar/54RSfXcsQzQoHEZM4mJlzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182291;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=kxYIxocHWdpw+0WxZz3sC2XJDKTces2PMpLzcIglGqU=;
	b=OOD/D83gOJCfVpqLGSp5Y5tizdfFeU4wh0OWyn/nwVqAgFAPetolSHEmGfNRMDSPHoVU
	 Y11E6y09hKA5M+0oxeqlXTobCEFRPteme/6Z3q9NIKNnmji0FFphYVncmW2tus3fnTvYK
	 gP+szJmWE+bAvRhds+pu8sQEKoHAfLVC4F+KRhDb5VIGyGu3i6io7+RUm/gp8zNqQCtUY
	 yIzhAv80of+RuvrGP+1/fhBpiIt6EtBYQmNU9vJM8FLsfXIHGCPnZzI8ND0XE6iWPq5IQ
	 XxYWNw7OD5txm0raa3X+OohWiTbBatFZmP0Jx84gdf9hD4CxKj0pcBKymz+P8E5N92g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfEUlB3g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 366C0606A338;
	Wed,  2 Dec 2026 03:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfEUlB3g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B25C51F00899;
	Wed,  2 Dec 2026 03:31:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796182290;
	bh=kxYIxocHWdpw+0WxZz3sC2XJDKTces2PMpLzcIglGqU=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=JfEUlB3g6mReU24lNzd+Q4xawQii5yTfYey4825xS7hTX/M4jlgMe93O5QKucWNTw
	 gfVYkLc02brBbhiiAhf0s25f4HZikiPb3CNdw3o82JFTpOSrek03D1Z+w2xS7n3Spm
	 iZqQmAarCsncMiyvWUsN26aWmRiL/V1cLpGg4Q3JVrGUod53UQAkz7B4L7cI4hbuAH
	 MafOLY3QYafnswvH632JK1ufSB7x77hll+T+ij6oLw1t+dLKbi4VuVRzjSzdi8p7Xz
	 flHOpd16OqAHMFiCwVhYXyr8cpDkTiQe9zAVisa54tYWmZAesuu4c38h+XRmIeSJ4u
	 9JCBqaBL2OBIQ==
Date: Tue, 1 Dec 2026 20:31:28 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: lv.yating@zte.com.cn
cc: conor@kernel.org, pjw@kernel.org, palmer@dabbelt.com, 
    aou@eecs.berkeley.edu, alex@ghiti.fr, corbet@lwn.net, 
    skhan@linuxfoundation.org, rdunlap@infradead.org, 
    linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
    liu.qingtao2@zte.com.cn, he.yilin@zte.com.cn, ye.zhihao1@zte.com.cn, 
    zhang.cheng35@zte.com.cn, hu.shengming@zte.com.cn, 
    linux-doc@vger.kernel.org
Subject: Re: [PATCH v2 2/2] riscv: hwprobe: Add LeapRise vendor extension?
 framework support
In-Reply-To: <20261121115149793vTP8Pscjt_Jn9lz8KG-Lr@zte.com.cn>
Message-ID: <32cb9e2e-2d26-b219-62b5-d2121b0c3fb3@kernel.org>
References: 20261120145117988UPrFJYA461pgTds3xOCwH@zte.com.cn,20261120150437672HnkUOWm6mhr5u-3Ha2pJQ@zte.com.cn,20261120-various-achiness-6c942b0c4803@spud <20261121115149793vTP8Pscjt_Jn9lz8KG-Lr@zte.com.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Sat, 21 Nov 2026, lv.yating@zte.com.cn wrote:

> Thanks for the clear explanation.  I'll drop patch 2 due to lack of
> real use case for the extension framework.
> 
> May I ask whether patch 1 (LEAPRISE_VENDOR_ID) can still be
> considered on its own? 

Seems like we might as well wait until something actually uses it?  


- Paul
