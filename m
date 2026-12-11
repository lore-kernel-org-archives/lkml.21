Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796994377;
	b=P+p+NsJDwWq25xtt+XFaqPKqmDBmyoGRQycJchTiYjvExNaCDgPKZQI0mZyM6yLe2eeM
	 tYv5MMtrbWn+NhSf97PYSHHG4GWd3g/7U47VfDW5y+i/JdpfchtBCcAo8yGYge7v3Se0K
	 TtpRhe2a4d7CrFihXaTpMMeY4usub2OPXYvj3HsFhJD0rCfyMg6y0Enn1JyYqex2gEll4
	 dCUgoQihoBx5eup+zr15RrQPO2mkJifIAz7knVuRjA+mzWel2HECg87bwUEs+JMrwcFnD
	 lJAbkR9H0IWANPIxbBEon1Uj3Y8MJr7voKUW+rotRfzIetMNUAwvltPU9R1sxnbCDgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TKe1IUUMWFmH1WFT+4gsmfOITfayeJNq3T0RkHj59UQ=;
	b=0SvFOzKUciIjpXiZawMxXHYTVaa8Hb5sOgJ5MOUJDw/qZX0JOUm8ZSiHZROQGTk7B9gm
	 kc4jVfJg/ldGwclqPN3kvr3myh3RJRdPqCrM7fBQVXx/55mfJyT4aScQzjLEI0s1E/wVg
	 hPRbLjexj8E1QSSnnlUozHtNnQnZteMcAqeOaQD6ZHx3TZx64cuOZFi+O/TvNJ11Urslv
	 vu21xCwW3ee94wMWz7YnbBQh/EcHyTAI2uF69jvXDNMcW0/EnsdyMLpk73UAgcg32g+l4
	 9LPNebwTV35tMsx9hZdMVDdvm7D+gx+OtBx1V/WUu5QLRMbCOqo9K4F/GIheuowfpDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rPVKs5ru;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C56B8606A336
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C56B8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rPVKs5ru
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c39f4c0791so59437e87.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:06:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796994375; cv=none;
        d=google.com; s=arc-20260327;
        b=hTnLa8EtA29vDgWxojzpVHNwmT1aEzBRhkhBvdi0Zh5ekM2TxtPRs/dr6N232r6BrH
         LCKrfGW20+aDQf43aEE0cERCzaXlHZzk7/J+3REJQOmLQanE60jzLU0GVbYHeFrwfVvX
         BcYH1kU3DtaNM+G7xP65Uu0U2pO3QLw0ZkLot3wHf6yjcjFy+W4zhEmnscAAtrUg/DXU
         Wu9yY1geLMild8NTQ9KjU/Ax36ehxQcYN00p+Bck4agw84trBbFdkM62p2Mq+0quim9x
         LZ293odcBWZiSJYofK2be9iSXSGtDj2VbwB4J8GVkpq2gKSir/J18YqqmJWpocdO41R2
         72OQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TKe1IUUMWFmH1WFT+4gsmfOITfayeJNq3T0RkHj59UQ=;
        fh=n+0V9x03MZLXnat8QqC/yooqTSZb75FPazR1UK9vRSY=;
        b=H8oZ7ATPS4e+F7+DrcubQRpck1kV0fuoakqqLNr2+cqfhYulvxFkcB/1wKV4dTj/Xa
         wV0v83RoQWJAs91b1H4lE2whVib/S4ukiOLjrbO+EAxD8iuiIzIyFIw9l0ac8TMeH2kb
         9SvCoJeU8xeJnAhJuD1NdimpkVk3fYYZMzZAiNudrbC6HsNV8Te1/DF1pxTQA4FOJVNG
         wKUUICX7b0EBEQ2vBXaOKkIAgppK7cMfCuWJlSt+l3F3OtfYrHXicpIDZcYuih+UiBM3
         wPQvt5TcMKKAJ5EmLYl+VqUwDNDTV1bEDYjQbmnQvQ6IHhxdgw7E/FayhB+iYbS6gMCP
         kEzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796994375; x=1797599175; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TKe1IUUMWFmH1WFT+4gsmfOITfayeJNq3T0RkHj59UQ=;
        b=rPVKs5ruE6WLjWES8TYxT0yTZgh7FCbv8EWjbYaDRo7wK50uo3ctmfc8LO3ORMhlEo
         k3Ref6JAuRLWCchZme2/PBC1FXzRFRJnJTilb4wD0o1ZzyGQkxcCjka6mJNMPwH5Kqz/
         +tepir4Tx0lHw6UwroL9hQW/3xpf+oLRDwyh/kfZ5MXCrGdIc1GEZWomMEzk3XQpDvSK
         AnofoujfwbeptOrrcoPyZErYBtka0qotRrqSmQc3UQl1oCVAxeLeIcNNOZnyE+FYoWvx
         T+NTKXnudQ02jfQdt0HdShl+b2ccVGhyZwIjvhZCfU475TSUbyk54DnUKN6nDaA1AN/F
         RrGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994375; x=1797599175;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TKe1IUUMWFmH1WFT+4gsmfOITfayeJNq3T0RkHj59UQ=;
        b=CkvUtcYp/eRvQgCWufcPg51PLz0VNeYz4vAHKAfjkH8/6S/FmSjy3+oy8GYH9iuhMz
         sjXdOlauXh1j0ZyGSQRbSe0EXYU5Edp32PnQwMuxy9JPxXcoaFV9xG+Jj+fYamgaShfU
         aQj6lrKMYu/ss46ZBzF6tpoyFTedKcd1rBPEW9f3qygxaRjjFBntFRZ5pUe3BsREtVEO
         AjQvLJcr+daqbzN9mpQ8WUBIDsyXbiukrbDLpFU7/s2jbFEwToz+MctsbR0q2Nnud0GA
         F7YYOSHaL27Vfo2szl/Vmul9FBEk7UMneRvpTdWG/XBDXU+XylQH1edvSzZ1wiaNHE7B
         b+Mg==
X-Forwarded-Encrypted: i=1; AL+hErG5rVemODywKUPcN+QRo3FZCEIjmyIf4VLImrNzHdkp6qvxXEyvJDLYbMIQA7WnOQuslBRJR+u0oTFe/wc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlSulZ531scQz7SqeZSXlo/fUet3iAB5Ja95Xq1RBgsHmiy0RF
	e0YopjMvVpmO1f4OdEHhHRWzMGKS3xJZmbtNpBpOuyyodRHdsfW4ybeTbCExe1e7D2lDpPTU7Go
	spj9CxlXtTynDj/lKCDc38nhZrBIpxzE=
X-Gm-Gg: AZFdTZfUGJaNJwgL2vN8o8Zb+ZRlF+95I+BcJVsLjJ0eCIACV/qoON/xqO/ZriatTrr
	3UD8vWTKp8J4B11geeMvNnCxHs2v4oFPOn/3C9nS0iGcRtNeqSlu8awh7Kz2eELmYix8oHsea5g
	hAPXIfrBaDAQ6hfjFLJZsnbCa7O6lxjiIQftvkl+ZLL5E2jAINffk2U4bHHaWDW+ea6zKgyLv7j
	ksulofvyvbWBV8QmmH1nikYjO9xPPALkxG38Jpu8gKhpLGpoCkEkovVbVpJIgpRW7ibqH4kqOKm
	gblQhdhldc/+mTMdHcWFrGnqrkBJS7uxf4/itvYUFvCnSLFH4HhLyquPW7HjfSwvqimek+DktQD
	7iUDimVVLS/fPqeF8/q+bCMPmO/6BJW3oxUpzT3PuPji1e6CRblozowBLBsAZ5ypDmOmbpf3lyx
	Tg61uNxNTobAjYn4psy60Wb8XdUiCMhytbvH5kVsTpjW+1UlVZdRAXM4zYihjJBqt3XKAeXiVWX
	E01Z2ZXZRyvv93B5t+MVO1BsjZgFfBl3n0ZPyoN8QJFPLpbopL/ixbQRRhJ1R6/iazWcYenrk+2
	ni54FYih0E21YfRm6g==
X-Received: by 2002:a05:6512:6d3:b0:5bf:fab6:c41a with SMTP id
 2adb3069b0e04-5c505535c45mr723670e87.3.1796994374813; Fri, 11 Dec 2026
 05:06:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261104-impl-flags-inner-v3-1-2968b1303d8b@kernel.org>
In-Reply-To: <20261104-impl-flags-inner-v3-1-2968b1303d8b@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Fri, 11 Dec 2026 14:06:03 +0100
X-Gm-Features: Aa3M54oSknZqyhNhGVEfkNfEYeMOsYVt8za3L86KU9QgiAVZ5sEqco2o8KogpNk
Message-ID: <CANiq72=uxd+ODRE0gOtwnJD_mY4dFaVs0MwCzHOCWiztxdCydg@mail.gmail.com>
Subject: Re: [PATCH v3] rust: impl_flags: add method to return underlying integer
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 4, 2026 at 2:44=E2=80=AFPM Andreas Hindborg <a.hindborg@kernel.=
org> wrote:
>
> Add a `bits` method to return a copy of the underlying integer used to
> represent the flags. This is useful when passing flag values to C APIs.
>
> The macro already generates a public `From<$flags> for $ty` conversion, s=
o
> this does not expose anything that was not already reachable by users of
> the generated types.
>
> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>

Applied to `rust-next` -- thanks!

Cheers,
Miguel
