Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798539437;
	b=4k2iFq7UiioNcpJ6f3qs++MZyXgF24RdMnihfezlvbC6GpPxABmJteeLwCFdtPhzMwDg
	 lScT/3DyfzifysuyLL80+h09jbUYS0AQrlzE6aXuDLNhLO7wGlEAgytk5DeiHF9VsXf/4
	 STzJh832LXA7dmzhvg8ahY9rWpZbaAIUCZWBPDPi+bMbK2jvoGtnsilm4ZkAb2/1hfjb9
	 Uu4IZg3mEO6bIk4Gy57CuU5D3AdfKong4H58PQqkjId9S62Ql9UoJpVFg8FHoa2zNNyLi
	 32eyR4FuRUkSRtwGFCT4YT/6WYxaARewEGIAyiywfEIA03xWwCBWpggeNHXU3xSp+Cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=M+j2qNE84OlMV0MgyDAAKuedB67A+fBCp122gnxX4co=;
	b=W/AUzUhsFg7xrIgPPDYP/YRlEpuSRWTXYK0zxCxVqBnBbXm1N8GrmXDbzRSCY6BUkxdI
	 Vcf88/e/6HSDbZ/gqiN3HAXQHrcdCgf1Plj0hmoMxbmnJ3NX90vznV86COMb+F+dnUvMk
	 qIrOvoILCn7b3h6JlmVvTphQrKLVJAUBX2sKijuxdyDz+M+SJN73jZV/E2It+Ts2BLiWz
	 QZ6zeTx+kJr3/bDCtGECXNz9bJ/O/4pdj1ihtzHYp+gtHIOiVT/usU8l/YX2/7/Coj+Gk
	 T160L2BpIWgf42Uh++ya+tAfKslWGaIOy4BZYRQ8IrRgV5wJtRJVs/gveGrAMGfpmoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w59TdENj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29AE4606A684
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29AE4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w59TdENj
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38431138772so7301786eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 02:17:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798539436; cv=none;
        d=google.com; s=arc-20260327;
        b=jeQEf9D9PCFt9v5I5gaZLAcYKQ/9vYWlQ6Vb/NvOQFgbxI9pk50VtfbLfb85NCBz75
         HuF4BZ5p5K189e8QXW85sSAeRPEZkwvLu2Qzxb0Rmd1TDIIfanYpDKc6gX0t0MxZp6dD
         mTEeFIfC2Y16Tbmf3qpcZfq/AqEYp5eizLxmtmMTwCGic+TUcJiUSVmmb+6RSulrIRzr
         TtDvgAHAxbRKj5x34JgooMruQP5zV5OSnJd3yAFPJ0uafGSDrsoYmgzKTclilynczKIl
         5nilECgHF3VXE92+F4Gs2+ZBwMVp0Bwf1u8KKALZPctnggtMhIKGYvWiBKSFd2Rp8l3G
         4iJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=M+j2qNE84OlMV0MgyDAAKuedB67A+fBCp122gnxX4co=;
        fh=QoaWP3/YlCVN3B3wQZl7Cksh7/DMJROzkvPQiLxrP2I=;
        b=qyNEHlna17fUdhomqDiZbXwCpSrDzL+B6no8tqoa9IJx9o9OcWVFuiQ6lrustjDpKp
         rVqdSTMSF+RnYPpA/8lsHjkwzUqbcsnOqpQtkAvR8fJ/MYZ1j95hnxgpZzptFErQzCAe
         rIN1jBWnoP5Tq/rTO7qRFWo1JQCX060LQsITNfX+gHLdvLSaz3zK3G1Ofl/IO4ZtNxWy
         rVOleJE/QlOUFCv4ga7lXhH9EiMZSrcaTT1ZpoqOoXHkFxOx6txIsMKe3T8jdzwvpQsk
         6RtjkMEsCsTAxIbPh1+/Zzuc2K/yOEe/QtLD+x8shTSLYEZ+hcSNneHAkbIXTnzBvbLr
         N5Sg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798539436; x=1799144236; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M+j2qNE84OlMV0MgyDAAKuedB67A+fBCp122gnxX4co=;
        b=w59TdENjAZN5jy4f+CTvTKTkaN7qaVw36xHhkcX4rQr6BGz+YpU7VSz8uPMvED7xF3
         SrbQnTiJpv7p+9DXdm38Y2YGkQxBORs0NO7FlmRozTCIRNIOwecAcZYvW69uclPJUvuf
         +lTJ+KUHqmp7k8Le/0NjpMQUpxvGFo6OfWl9KGz5wkbW0vE/KUMD2UkQ1LBi9VGeX5Tp
         93w9pkVXf+CUEFPAd/2WEJ6Iy4/vobeCfaJMRv94JJi3z1z9mPIt+X3eRoXfNOzvmnNB
         pW8qy+Z6ANRG16SqFEbFOP+D+1zNdS8q95JSGNxwDXQQrmeJi7csFD3qZfkgBN47bG2u
         VgAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798539436; x=1799144236;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M+j2qNE84OlMV0MgyDAAKuedB67A+fBCp122gnxX4co=;
        b=QFIUiOKpsREQa7p9OwDu6jRCPbZx2BddcSGf5kxmFaRraQFLBIdQAd/LaEKZlqNlgS
         n0s05t3d2HKqskiwszSUVtih0nWlVMYqo7ge3oJnwKmleAbODixwnaBG/m4I55KvFA6G
         1xgz4djwniLXX/BGUc5ng3eNvF2phERCuotWOOKRio/3lHykVER5/dXRQWFTZrHCz+pb
         fvXMdHxnpEhMyIlgDkNgTkWTFLb7PNRycPzzwR5c50nP1kmzJVKgeP6TZ7I7NXRA0301
         tFO/C7AwtnunCKSGqJUrJYLbAMzCVf9XJh/KD9VuOXFE2mY2uMrWQYYZuP+keiP9zcVY
         mzjg==
X-Forwarded-Encrypted: i=1; AL+hErHK8sLJiwc38yi9wjoMQ5kt8RcQQys2pv1SYHF09tjWH42n2By7r2hD3L2YaWBipGDHDk+U7+kY3tZ18cQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGn7uNpQ2Jvy6bzvJQYh7WyKN8J1IMjqd+fT8LmOph7fw3NQRzj
	P/lyg6lmMDxq1k0FScu3sAz7whMjiisfttshXFrrmxXZ+yaIhtYzemIF1oXSaMzRFgzZ6F/G7dy
	bQUYzpjUjpE1mL/YRf8qTdCzFbElymQ8=
X-Gm-Gg: AZFdTZeJHqr+2Po2t8agfitbUAGK1zW/ihVLuotv32Hald9oLThA07wQfD3M4RQD3LS
	Sn8TnzZMGbL7c2FJnZZ/+Om4ftR4TU+SSk4zI+EnVKsz3l08SKiTK7/31zVi16hRruUqSnBaPZN
	JgyArLHXxF+gkT/jdOPbYXcGWFnLUAXYJbyjcFpGHaErNjwwEDlj4nA0ytL0oW0PcSEUChMfG8k
	OyBYizcSuaj9UTKHEGBUNwamix/qu55vjDy3Ist8dKk9OdcAuaoTVQz8+MdYnWAsiJZCJKksr23
	qFOjpl8FjpgbgBbANBBkCo4DszBKWSJJTFxj+xJ7jGqJtN/l6qTrGzDbfl3y18sskVpXcPKAQv3
	uyK5eOVAUizuJSVlIGRdy2icHJsDHiU9tHqJsZHE0tePJfuvP49R/76kTt49wBK0AFt+cCyi3iK
	0Q24Q/ygNXTLJtPT2TZw==
X-Received: by 2002:a05:7300:6da2:b0:38d:d54:5ce2 with SMTP id
 5a478bee46e88-38d0d545f4bmr27370761eec.21.1798539435852; Tue, 29 Dec 2026
 02:17:15 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 29 Dec 2026 02:17:15 -0800
In-Reply-To: <20261229-uncovered-hedgehog-of-might-8b6b0a@quoll>
References: <20261228-b4-hi3516cv610-i2c-v1-0-73099003ab35@gmail.com>
 <20261228-b4-hi3516cv610-i2c-v1-2-73099003ab35@gmail.com> <20261229-uncovered-hedgehog-of-might-8b6b0a@quoll>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: yf l <lyf98405@gmail.com>
Date: Tue, 29 Dec 2026 02:17:15 -0800
X-Gm-Features: Aa3M54qZVaHsICMmOPsfHldIh9UU5e2cws3S_NnLwEBcIcIAKTZKTM-cotmhmSk
Message-ID: <CAGB8mR-eOQ0P-djnwWQFiqk_YTpRtQOht2U0Ta66Uk=UnUNb2w@mail.gmail.com>
Subject: Re: [PATCH 2/2] i2c: hi3516cv610: Add HiSilicon Hi3516CV610 I2C
 controller driver
To: Krzysztof Kozlowski <krzk@kernel.org>, Liu Yufei <lyf98405@gmail.com>, 
	Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-i2c@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 29, 2026 at 09:48:08AM +0100, Krzysztof Kozlowski wrote:
> On Mon, Dec 28, 2026 at 05:01:04PM +0800, Liu Yufei wrote:
> > +config I2C_HI3516CV610
> > +	tristate "HiSilicon Hi3516CV610 I2C controller"
> > +	depends on ARCH_HISI || COMPILE_TEST
>
> Where is the HI3516CV610 SoC patchset? Why would we want a driver for
> hardware which is currently completely unusable?

I am currently working on the bring-up for this SoC.
The clock driver series [1] is currently waiting for review on the
driver part. The clock dt-bindings only have a minor change requested
left, and I am waiting for feedback on the driver before sending v3.

The minimal SoC DTS is waiting on the clock bindings so it does not
lack a clock source (and to avoid cross-tree header dependencies).

[1] https://lore.kernel.org/all/20261217-b4-hi3516cv610-clk-v2-0-f51053c3d8b1@gmail.com/
