Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796205496;
	b=vrwSEASK2qLg4w6EP5RUHSkWUc4QulqhFJCP95o+DR32CJdK1tzlR6B246qbTAS0CfVT
	 279G1cJ7RyTUsE9a1U4mXLNkKanXrcnZ5XxfzCvpsATkKYz1RqDUndNhtltXcA6s+Janf
	 i63mNCZCP3yDEhNEvzpcoNE1Cm5MM/PLpWG5A0pXIyQpprL53eknZZmw6OZ3DUFw2AyPI
	 cjB2dXT03ycC+5BlcqAVYFvEz3nV4UcBpb0NJyAE9zhrMue5O/s/PfTs8C5hBy9POjOdD
	 reUhAIHXwTv00LmGCe8GyCeoddx8THbh7+rVTwp9acxyOcNL6xKMY2I7Dk6rG2G6EUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=s32fiL/SwPzWyLddv1JbLbAHuY1lme6B+hZgVMUIhVA=;
	b=UjML3UImyoRNJyRFBIZRAW8o+ODRiLoocTurh16CTKhPP5q+liBa27b4ScBbgUW4NYQs
	 8NRKs5d9TDz6Y46xkVOa3xdUP2ZRaWADM7skYirnwBDy17MeqoSqI0oBx7WIZgDtzCY+e
	 2ohpQjISmmMstxh08pXI68gxhOUxMIyxPWosP61H8vcDRHvtpO2UjQHl/5pihXEvMDkdk
	 zOZytHZAhyMvp48lABLzZG39qGv0UCUsk89ZmzqI0hUgnWO8m3n3A2Hcq/5pTNYdCPE72
	 Hi5vHQ1NKUXnSSnG8GSgxv0g75SEfwPb1Zod9G+X8uFv6Et6o9clI8FPo7r+ZBpttIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnvxx4bQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74229606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74229606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnvxx4bQ
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f02f04a426so97360135ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:58:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796205496; cv=none;
        d=google.com; s=arc-20260327;
        b=k7VJumGMeMEZvcpnID6zAfC9UPDRMfLqYzYPaIBFdVOv9VyH1vOAsCBles0Jikx3J1
         lWDCrJAvn/gP4Xh3q6nG3Vn1RZYJJtNdo07wb0jfiU4m8SiA/dRuFTvTaOM+azVDMPqh
         7yK0DJKLGu5lCM7YzWghRjZlkNxfeX3XL3uqSY5/qqkI9VOvjBHc/kIu5X37bhof0BZy
         xUAu3M0WUZtZom7F5LS9arn4s5b6buoi1OlpPPmEGLmu+VTpE2rFKJs9zQWWp/iFacB/
         uCtGVsSZMm+6ZsQmghgBKIfOMxuXCgUgPbAuOPbyN5tzhLGkp0276Bg9djfL8S/GD3Qn
         H1VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=s32fiL/SwPzWyLddv1JbLbAHuY1lme6B+hZgVMUIhVA=;
        fh=IBkT72v2WylRicMNrBn+1ZrCr9jJO7kIvg6j02EVlcI=;
        b=I7l8YRNccaiHtZvydjErnRQHpkm1KMdCzgXN5vXA7EOj5ut9Dj65b6fYzHbcrRaTA+
         X2rOTUdc6OIoEihMs83Y5Nse/GlrHl1uHUm5Dg8s86zbirk3VrMyYvTvk7I9VnFUTEg2
         xqL1PXTAZPeIJUAiyy/i+Csb2MYPilKP/UuCUg5oBDk+VNldsohaxeEyytHvJ+hI36xU
         9h6TcoXrK8cTcQppqTpCfyJhsieUfDcwjRfIbauDMxyfwohdII8Uzme64ykApOWFg7B3
         T7T+5TTpeuUG7z8MLRCyEsT4XRm7trMDwZa7tdtoOZBgzAhzmE15AABZ+YRRcE0fqhKE
         3U5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205496; x=1796810296; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s32fiL/SwPzWyLddv1JbLbAHuY1lme6B+hZgVMUIhVA=;
        b=qnvxx4bQS60TKP4sjQNSFkpaXDj/lvEsDKS4RrI4aKW1Qezjp5xVB2nEt20xpTb7zL
         viBUp/jIEMCeBz2Ve0+Djjbm69NSgjz4WUT2tuiAmGP6CNDwQxKJT9UDOizASwECOuHW
         PAwSVOrWbPn1Smjbss6iVw3jD+KZrKl8rBDWcoRGVRDVcbts1l7mK/xhyDpk8vhncbgR
         gQNMS7ad57RGcHYlW9xVh30k288z1nQXy9/bOzmO1T1y7I465kEZwsLdcUmj/Adq5Pys
         n/oh2nyyYaNZnpcmNxEx/+JiZrRpEZLkDp4UdCkxw/JiBB4ZnQimKBp5obloZZOE2tMP
         db5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205496; x=1796810296;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s32fiL/SwPzWyLddv1JbLbAHuY1lme6B+hZgVMUIhVA=;
        b=rrkJj4YY8U4Zfs23Sr9V2ACR0h+n7aS7JKTzfHjxle2PskbhFt2Z8Zdd2w6fjtrO70
         ONdGz2k3SRede4w2pjSWav++uXgMsjMC5Ulbb2+EVBFkHDf8etPi6fJ81r3JkCxInju+
         q28dhwfoY7O0JmnAmBJNQFfF6z9JMF6A7+je1etRRj8BszL7bQxQRDlglWHeQoKUDPkE
         WmWLS//6133/PkVzlWdekeJHA8M1wL+5SZgmu0M8Kx17BjBdjw3wG80e+WJ5t8dVP3lQ
         mgd3VkxehWnDcSAD4n1pfQ9PED1hmm5pxIvS7mpdLzAe+5Pp5lKwPkAhB1S8Fh4gEeEQ
         oySw==
X-Forwarded-Encrypted: i=1; AL+hErFz8+Its3gJ/VdSWs2+T40WYTOyFfcSqJi6hHGJJJ8HDsK9uH3axGa3zwncWX+g2O0R9A/KLkcSupp1r1I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TuSvrcfAwnkpPowcbF3bevbLqTYWQF2Rl396RbqYsJStz9UKG
	EbGuMbkff5Y52ZocAGyBhbu3otlzZkvS0DhqCQ2xYfgR0VEd9Kb/V7NvC2JprZQwqcWsS5v/kLx
	NtVyOLyjUU87SB2T/H6KqM7VDIpRNmIg=
X-Gm-Gg: AZFdTZcd+9UP3h1jHTss1S+qT0+Bamr0PFbzMfeDLRw7C3iHG/lgiWwuMSxUOkERLrx
	nhlYYw3Pi0a8PJa8z2lLaJRtNuuYwawB/SQOw3DprQG5YdP///T4Lv5jO96axDePHlxximZBwbd
	9e42F0z9Ura24attzdewuhzk122+O7+porpNXqJG6zyT4yE08/Iq6PA0A0dmAC3CiTXINdvbaeS
	8q6EaGFix1BKXsXeNh8IUAicFvps4o4K5YsXD+HinEOBfOaffowyTBbLummRkw8PPFD9Ur++v9R
	gkhzFMsrg16RZORDTrrU9p8kHQmR3EK71ggqLMQ0Dfge+EiI6hBVZ2J3EUUOHgZ2yBZeQHITFY/
	ITT0m2se2oqgpiMPHavJURSmjuif4er8NGt8V
X-Received: by 2002:a17:902:e5c5:b0:2ed:a96:8a03 with SMTP id
 d9443c01a7336-2f03f27e77amr381917095ad.55.1796205495615; Wed, 02 Dec 2026
 01:58:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125222513.1446099-1-elkin@google.com>
In-Reply-To: <20261125222513.1446099-1-elkin@google.com>
From: Iker Pedrosa <ikerpedrosam@gmail.com>
Date: Wed, 2 Dec 2026 10:58:03 +0100
X-Gm-Features: Aa3M54qstH1U86bNjSZOvrW-mBfnbHDpN1OfwC5dvturBIQ8TL9PM22hkv7-_20
Message-ID: <CABdCQ=O8dim1zLQOjpubjUWw_c_gtr60mKejtc9KpiSEHbdz6g@mail.gmail.com>
Subject: Re: [PATCH 0/3] drm/sitronix: st7920: fix SPI DMA buffer, unplug
 guard, and row address
To: Elkin Cruz <elkin@google.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com
Content-Type: text/plain; charset="UTF-8"

Series looks good.

Reviewed-by: Iker Pedrosa <ikerpedrosam@gmail.com>
