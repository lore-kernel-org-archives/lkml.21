Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743299;
	b=m8qNHjDHyv/Mbv+312kY0hbdgP9ihVXOUrglmh2+vQXo6qv8mEGcFIqQ3kc4Vy/5SYEp
	 fYZeunD9XDXbheSETpC6MTkbc6oUCHtZ2NaHDxUyKlc0xz5KOcHcnxS9eqDmCoi7fckNR
	 Xsx3+uSDcpqiOpBcNnmaBMXC4/nlCnwaHY2f4JR5l/ouNCXDBeRTH9DxuPYRyguGeMW0g
	 fdVzBIbSuIvUUH4fdSJPNVw9jfBvjFQMG5UVb3YezHgzfefceH70tXwJBU7NUQYAWGZG+
	 e2Z8aslJHCF+uu8MPo+2Vs3yLG3XRWCLVOXrJa+qg0JgqFr5vtc8cRVM05u294sunsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=KHYw+9kOq60JZF48dgo5zpF0S0F5DlMFAP6WZfFMw1A=;
	b=CuA0rl7tcKmnVNMp2jiYwBncLA4RpHuLpRBtKdj0zKqsfWoQoishBaz6b9kOsSU6isJF
	 4VmWvZRTzQqaufSIxqGjSCsvyGEBeD5bO+GbWcQSbWeeGyTJoYVs38+EMTqAHi8qUtEd2
	 Vn3PJymQR5eLSaks6XoVbfZR0RyNpBEqwmRKbhEPyHv5quWy9/NR8MhLRDqrp8Yr+oUQN
	 cmHr1nfRqjVAnSbS1CGj5wZAFgMyJUc0pK3zMPDlJGgU23mG0c4tUZUYcil2zeQ5Z39LE
	 cJwNAviGgm06z/rPEgAGLi+jhxp1cg6ymzuvy4zKv2VCudV3uoC122mFYdTIxAh2dNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i2UDl7WK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D14606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97D14606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i2UDl7WK
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71b0d330acfso753316eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:21:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796743298; cv=none;
        d=google.com; s=arc-20260327;
        b=PgQwyJCFox1IxaIjTPzv9ZDXL9H9vvtV77KHzGeI2wEy1VNLBzyYqoR3EoePuj/au/
         ng9wOZU2z5AHmB8p5NYOkcgB8bwwr+/h4vW0LyI/ZdTBrbAGVYPB6+VqHOr7AZvGg4JZ
         tO5j5nt29WU+1F1XE71gknupGCvk9qjn/UAjAOCUt7iU7Kh5c+evJRoKL7mrxgKGhTRJ
         +XkyyD+4ygjXhJlgA6xXy0D6RDFseuX7W9qwIVXYSMdiz88/46tcvbDvXCtrJb+0nzjK
         MowP6fU7460iYKtE4u2osUPzkvVrsICZs37Mvt0qJVa8Asp/eqQHFEK/G6jg1bATa3Rd
         t9fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=KHYw+9kOq60JZF48dgo5zpF0S0F5DlMFAP6WZfFMw1A=;
        fh=Btplx7hZPE1ST8WU7u42zw3OdIS2bC9MdP2nAYxfLg4=;
        b=fKCmuhrVQSGesJlNGarg2D7rz6mVY9jPkY6Djh1U7m0dr9NEo6qRv9a4Y4mAm68EVY
         abdVvpPxrUQvDEorssxcOl1mMItQhIFR7jykwiZY3lW7Z81j00MYQYUl3vtjtAilAvTu
         edLCR8xdBWElFF2Ie7qc3FD1eBxBI0hgwgtH3tRc3TDeHdIKzq8iKXlpWLoFKM8VSEzS
         uF60eLONGPbr685pADDJOhs+I9NZ5e1mB9hc/gCSRLnJPOh7kdjbmKuS57i+fCcz15Kj
         UBV0yPeyo5oZ6k8+5WSV7w3QWLiFrN6Mx0g36wwgUjtH01o74u819Ne0m7Fb5I68FDZf
         vfIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743298; x=1797348098; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KHYw+9kOq60JZF48dgo5zpF0S0F5DlMFAP6WZfFMw1A=;
        b=i2UDl7WKEENtVXzbtv7AdT7G+8eAoSfaOhm7B7BEYRhcTMbNtbH2R4iTznZVa0Jh5q
         mFeqaURsEkrqt32I0jZG9/C4vAAig9754J2oCJrAYkNij9aeNt0R8uhB8oXiFBGyUQNO
         9IFrGE5oYvuyqlX6vfVZ/XBaBXWNk+VD3eIklb75zBRW0uvFetnoMOBzrFVk2UtBxhUU
         cc5g3qR9vLjLpvJUNWxxgsLJNNxgO4SKi66eQwm3jOe3sTOvFKPNcyu/9XknONV4D1b0
         jGyIjCAOmNuQ5XVLRGvCgreMHDcANITMDDqY5NLODarELbOqHu/tAPPha/EiEIhyvh5X
         4XSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743298; x=1797348098;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KHYw+9kOq60JZF48dgo5zpF0S0F5DlMFAP6WZfFMw1A=;
        b=QQd/ZlBwXNoujl8sBWOpSzTAQ5XVBCthONngvT4t9vFSNzqD9GUxEJquyl+wu3tcEX
         FQueyGtd5uWdYowSB4X/9bY7H8Si8OuVf/CjOoun9LodXkt0ogSX13b83Z6yGqpu0ZCx
         LLeFUjDDb5FkKXEZvY8Hslgfv9dLEU296FzD4X2P3Ny3LCjqxSOBdw53yF7jZ/jrnmZT
         P5eS+m814hFmPEo01tEMKi3ZZikzktQFX5l7Rc+k623wZKcZ0+2L6HDyovUukM+4vphO
         YmWmGVcjHocvqB8Bk4FpJASRVuEYzhIQLdCpKEqhSFhKk9fzWmwtKvutRfx+eoQBGOp7
         yqAw==
X-Forwarded-Encrypted: i=1; AL+hErGRSxM9CiuP818J/0sw0kGsKT2Ym/lkDfLZOASeHl4Drb0gwGG49XCTll97EEaIw9s56h9+bkWfl2m5srs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hl9h3s6k+I8qojiaVAx/aS51RIKK2o+dde5+PjCAYjYosYwVA
	mBOMpoeSsovebwS51XQz4iR/oVzgEKh4crJ3NZHV/6Rv6yTPNQ6tGCFKLwbZ8xz6WFZBtafIQnl
	wjBSbBgmqqk2d9YM8az99xlWTBKbUu+E=
X-Gm-Gg: AZFdTZeywSIljW/kGl+nHX8vcE1OtmbXXRGwcIj0aOY5AU31ISvWzotc8VpPC2u9rAM
	FJnPD3G4vh71QOd6NcZgLJhZdlDshql6RW99B1HpFmfkcOtkVt0Ciueee9MEeoDTir7e9lLqFh9
	Yj+pJkQE5z52fyi+zaGmwqdvFFMfjz0Zcf+7FJvXCA6TVw9/7d7EXPJJHeBNSFCbfRnRVlBoG8R
	GCuWRouUyK2XihZvIwKWtxu2yl1KILeShE3/GzlqIzYYaGgihg8DiCOJzLyfh0mNwVzOOk8HiId
	OS+eeYAv4FAtwhb7sdkjnw0vUZk7RpgmCSqF4/YdJu/uziw0QkuIFlnHgvRvrDEArROgAAubqxV
	ltsLEftuRf24S+euPxwthRYAk5qeXQ3DT/d48qr2ypTlDCWs19gH2CcSwYHg=
X-Received: by 2002:a05:6820:1621:b0:71a:f24a:a3ab with SMTP id
 006d021491bc7-71c1b05030bmr2219280eaf.44.1796743298131; Tue, 08 Dec 2026
 07:21:38 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 07:21:37 -0800
In-Reply-To: <b7aa7714-d331-4801-8c1b-27fe6fcf8a62@amd.com>
References: <CAOFUVe5OvJw7SKNLc=9MG3BroVcavz+6q6N9Eg2ZtmnDHVmNZg@mail.gmail.com>
 <b7aa7714-d331-4801-8c1b-27fe6fcf8a62@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yuhan Ren <kh05ifr4nd98@gmail.com>
Date: Tue, 8 Dec 2026 07:21:37 -0800
X-Gm-Features: Aa3M54oJ5K-1FbFcdHxIe-64x1I757I8pqjzzWhDlY5UHQfOrnB2wOQ0AaKyIzo
Message-ID: <CAOFUVe48HW4wza1ya0GXQ_Xoxr-1X57W=5pu8-6uW1F-aHsqCQ@mail.gmail.com>
Subject: Re: [PATCH] x86/sev: Fix string I/O count and retry in vc_handle_ioio()
To: Tom Lendacky <thomas.lendacky@amd.com>, Yuhan Ren <kh05ifr4nd98@gmail.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Joerg Roedel <joro@8bytes.org>, Ashish Kalra <ashish.kalra@amd.com>, "H. Peter Anvin" <hpa@zytor.com>, 
	linux-coco@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 08, 2026 at 08:02:01AM -0600, Tom Lendacky wrote:
> If you reach this else, then ret is ES_OK, already. So I would prefer to see:
>
> 		if (exit_info_1 & IOIO_REP) {
> 			regs->cx -= exit_info_2;
> 			if (regs->cx)
> 				ret = ES_RETRY;
> 		}

Thanks for the review, Tom. That's much cleaner -- I will send v2 shortly.

Best,
Yuhan
