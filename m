Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924999;
	b=rDcqoVddo8Lb0EW89pOhP26FDglkPbX7hga6UT+ntYY3RSKQpCtcqd3G0pwk25tuvnaw
	 4/AetYogLvMnF0ozuYIIrw+XRD9sM9iFuA4EE+lIwieI+PMU6PIsQuz89eCCUNa0dFX6h
	 SzACE8CnU2n1hK5xO/7rFXhhiMIFxR1+tm8xPquS5X2hTO3x3G0dQRXV+pSBxuPsLNdF1
	 DQd6la/mL6SZLiGnYAuS8dybgzo5+Y1aWDKK3/2RtXnK8Y6enPEjY6B5f27MzVD2b/vXw
	 9Pn+Os3Qc8vR6KfeQIb/0XnFrtC7fGNInTq0Gv+Uc4hmX5OXDDdQUiebyK/dmFJUVOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QBBONuKmIi9mZL0WHBMA7Pn9M8mbCoPWFhCSTMJ/4xA=;
	b=5YFQHNGtvX6C1lFXDA4xuCPQNwxrNdKAb47pbnTXJXvW67R+MAUNe85dAllYs/fULcwf
	 42tEeaXv9JPCmzrDcBnNFiow9ZB+GXmh5Kzjq/P2ODx1BaVpEwa/pr17388Lk0xCKxq5c
	 SbIc0z/Ca9wPFZcGDTRA7hb/drwf30Z+Jr/AO8NdFbXIVSa0+0BsmpwzTnhdG4Gta2nMm
	 CTHTu6OtyAFF7av9XBX/6uc9IttGuC/uQDgthfF1SSCUOPBwK7RfcWRFzWgWbbxZY6+Nj
	 1gOHgp7I8AkItep2GQar0ZCZVg3Fdy23rC7Jk7VyQgAwgB2ZJd9in5HPJGZNINdDidg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XblnL26g;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07AAB606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 04:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07AAB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XblnL26g
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3ac78f4c10bso4164259a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 20:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795924998; x=1796529798; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QBBONuKmIi9mZL0WHBMA7Pn9M8mbCoPWFhCSTMJ/4xA=;
        b=XblnL26gZ0x5sKmxmB22h4RsYVxJ3bhx9pMw0VoQaBQvAsA0TZqTfHHzW3QcBC+LJZ
         1TIFcXGCIYmwaTK8HLj101kNgw8cy1xRjiIluMQxJo0x26D66LNu8JtgKgQ8zCzK0H19
         VJdkLlh/TWrRgro7XvA0E+3Nm+DD5MVdw1Ml1jZtJPu39y3VUHvJTutzfFYdFj/WNgty
         rtFTcs52rJvMU2V8b3WAqVBoH4VT3gkIu5YvFiXkmIfT3f9spTl1VDQnuWBR2qdxjQp+
         y872ZKWROLzOg3hS4e4k96V9oJyLEsWuCCFGGRgtE8ggb3WLpWKADTkKY7rIBasA1pcv
         QMqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924998; x=1796529798;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QBBONuKmIi9mZL0WHBMA7Pn9M8mbCoPWFhCSTMJ/4xA=;
        b=lSLfsJamHYSjvcxm4hsFh5dsJCpCq/k9hVO6at3KAG1qg0SYUBgb6Au/SwB0fVLHS4
         9dZeIHAv9cOjTNNnqfAGxdMQlaLGm7sRRpozFdqmwku02nQPiBcTGJ7UwEQEL6o1v1EG
         xp9bgoKbeXmMlgKsn5+TvUMo4Enaf29dlxtMOvQ29wnneS8RuRCrsuX2UMEGm9qoAcfq
         33Dr/Q+B8wbhnl8PXTyn+hyFs/fh/unjtS56sUBasHZhoWh+/GgKM9eyQOfJ9BXRgD5G
         ta9/jtbtMOqiPFHCoJI0H83Jt81ZYL29ULhUz0ifn8IiTAJCEwRzxkC7hoAA5C+T+Ope
         RC1g==
X-Forwarded-Encrypted: i=1; AL+hErFpIdAchdEFXH4NB0R2hmMrw5eqKCxzS7NLHwPdQcmLK0ltajlbSA1eorGaWR2/P8oZFioEd0wAVO6rugE=@vger.kernel.org
X-Gm-Message-State: APuU4Z++RlsjNi7VZUgFrurl7lJMc862dEGF0YaAeBiN1UHN32rKudWN
	B54cf41CiDhGpv59laTKFb/6JkjtVqI70ypXZ1Sv4JN/452ckbEC3Bf3
X-Gm-Gg: AZFdTZdbiyl6K3WwKJDif5M3IYj8Xpb9qPbhTBxf8RTu94LynUyJ73/z8UyhVM0Fsu5
	rq0b9iLk1tHYyKdhJN8D1r9hQx9r8mdCtggz3gtBo+cTPMWKdVx0BgjDSGyZ2HdYRp1CP7/owvC
	JmW/i3lXek+FhqryRlnOtWmjUlqZBFlj13ERieKlFyZULXskUEM2E/E+YS6lLkXJInaaMx1LTs9
	hwmeE3+m3oGnG5KPFXnGpABG+5AZQweG3nhLYyJZbgBJr1c78DzZZenNmqGhQfyUHrGU5+0X0+m
	02YUCSDh/M/fOLVxhwKWLwgLBYF3xjaWfySViUgQHZ7WGPQ4i/jXaxdcFw3APx7uS0A88MRaysH
	EszUnkQPHqaKJOxDtZTHo94f8uYRv7lBVIAczySRZHwaCuVkoWbqpGCgSPVU66NtYf3QG2WYXIp
	yUw9O/Guh5bDDuY4b0EerMMxTt7jVV+8sl3jCc46Zc1OAxDTd+VIniVc3KU+kzgk7TMYXXG3RgW
	AJwRpPn4pOMY/jy64oIBMHbXmFAF6+kjHgdlVy4Q1rPgecaDCjPSASk2QNz9hmXaFGhMh/m9ZE1
	PVuRwHmFfdRIGKaKM5ucGG7S5No=
X-Received: by 2002:a17:90b:5543:b0:3a7:250:333e with SMTP id 98e67ed59e1d1-3b41c8dd197mr28700632a91.11.1795924998271;
        Sat, 28 Nov 2026 20:03:18 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm30085660a91.5.2026.11.28.20.03.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 20:03:17 -0800 (PST)
Date: Sun, 29 Nov 2026 12:03:06 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: "GUO Ren (XuanTie)" <guoren@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Inochi Amaoto <inochiama@outlook.com>, Inochi Amaoto <inochiama@gmail.com>, 
	Samuel Holland <samuel.holland@sifive.com>, Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	Chen Wang <chen.wang@linux.dev>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-csky@vger.kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: interrupt-controller: Add
 csky,c900-aclint-sswi compatible
Message-ID: <awujpqBwzap2_nF4@inochi.infowork>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
 <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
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
In-Reply-To: <20261129-sswi-v1-2-003d9b8b9588@kernel.org>

On Sun, Nov 29, 2026 at 03:25:21AM +0000, GUO Ren (XuanTie) wrote:
> Add the "csky,c900-aclint-sswi" compatible for the XuanTie C9XX SSWI
> device. The "thead,c900-aclint-sswi" compatible is deprecated.
> 
> Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
> ---
>  .../bindings/interrupt-controller/thead,c900-aclint-sswi.yaml         | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> index 0b34ed5b4639..edaf3af49912 100644
> --- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> +++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
> @@ -18,13 +18,15 @@ description:
>  
>    Following variants of the SSWI ACLINT supported, using dedicated
>    compatible string
> -  - THEAD C900
> +  - THEAD C900 (deprecated)
>    - MIPS P8700
> +  - C-SKY C900
>  
>  properties:
>    compatible:
>      oneOf:
>        - enum:
> +          - csky,c900-aclint-sswi
>            - mips,p8700-aclint-sswi
>            - spacemit,k3-aclint-sswi
>        - items:
> 
> -- 
> 2.43.0
> 

Hi Guo, 

Since T-HEAD C900 is marked as deprecated, is it better to also mark the
compatible thead,c900-aclint-sswi as deprecated.

Regards,
Inochi

