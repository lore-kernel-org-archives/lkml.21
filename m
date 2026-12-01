Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796144472;
	b=SxXFw2lvD40SomAXegSTrGH/+592I91eFGI3tuy8nZL+HCBQ5rkS3Ic3xXK938IhqDq4
	 1V2rwTPsV4H0UFYTc/pFgxIqaJktjsamP4ECNsMh8jeGN73jfOuiFMztU/8Dljiuu5F7G
	 TDcHTG0HaoWWWofh8tp+39MTus+/IMo6SdLAmt8fTovoiXmXgRuguA2itgr7sGWEEMVEm
	 ARtfiksfqM4eRrKAPLz73Ehq5nNoJ39N9ExDuQEh7k2buZgNsJ0IV6BPkx1TOJ6WeSU+k
	 IGXzvKJ1UjP2EKdkK+mhyfxh2jQtEEt4TsayhDIM8xelMPdyjq3F/k1q3DQgtsxXyFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mIc0eBS/PJN5Q/m4uybFAw2bCcYMJ3EAZaRtQlMHxBU=;
	b=u0GmCxTCOPj2K7e2I0ct8fQ2ezMIr2eaMbNuX7Kqw1DCGL95i2Mg+uB0Bu3b6VyQmyWD
	 M3nwa7knKW+wywe94UA2uHsMeFmh9AW77r//LV6KFYFggSgpvU0I5P8r+WJU70gqRQeCV
	 MRWTrDAw2ENrCIchXSTuBcaaBMVBsYP1TPt9gNbyA1/ISMEyMAM5pbpbx4jZD1Sii7PVe
	 lhDf7x9550Ih4KC3vpGu3p1sT9f+9l92ZEZ+0eb4/6KI4WmWavJs+R+5sdrjjxkeWWyt3
	 6Csx9eE/wLNu6dREl0+nQaHzk9WX/cBX6BgeNidOiKb5JYePY4YdAhAA9NIvRHfy+aQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v5eea5bZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC82D606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC82D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v5eea5bZ
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3af959b569aso6870041fa.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:01:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796144470; cv=none;
        d=google.com; s=arc-20260327;
        b=CtU3ctzBNjwApf0eHJasHgXg6T4ctvq7ybBaJZBK9eH7aDVAf92AyLhyCegG+wRmk3
         oBySXfvf5lTNgiborFmLC5OFNCoRT61OuDh0FBvMBR7osDMTh6dLOn9e66N+Wd+ITVpB
         eCsmVswUQa5LHXBUW4eMySJJfJbIK6WXk9uMOnyHEYMni5IzxOxFGy0kylVdijdPcUnb
         h24Z/8P7TroTun+Jxm2yNGSPZJIDX6HQJK/9YKl5r0XXZvAqr2r4y6YVJ1nqSxdeLDC4
         ejLtKyiFSndvaP7WN1PPwE7mZB/QXudF4SmL/RMKDdrcz996DjPI15ckVR1yF0xLv1PG
         wjOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mIc0eBS/PJN5Q/m4uybFAw2bCcYMJ3EAZaRtQlMHxBU=;
        fh=tswi2LfSU216kxw+bASu24zZOrGVPZwM8Y/rPvq6HZo=;
        b=pkrlbApIPjFNavm99H16RRxiKj1dyiEO1rGB06trGMLMeZSOQgxqS0kbbMo5n1Gqzv
         8tXgeHFiOcqelfch3DPLN2cr40rf5U7qbDKw8eca3OVjy7FLB4HatrtmrtIbdtgJhAc2
         9T2NiDCC8+U4twyrs7lGu809s5dUQx8sK9jsiuy+PGRlRMQN3pu0ILdCEREuy0WYGs38
         LDJSyJeLZEg02VMprXXdVTLxAEul4N+/bqZmuBJUXgKQ14Bm4BaZTKtWX8+fO8dfBxeg
         rLiGVpenGe0GhHmQozl7PTbeh3DuuAI5zzDjtiEZQbUlWNTdBxqE54zidQ1WRKbzxWpl
         JYyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796144470; x=1796749270; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mIc0eBS/PJN5Q/m4uybFAw2bCcYMJ3EAZaRtQlMHxBU=;
        b=v5eea5bZFynu5iVuvBFR90SOGwEHIOqmsJFriKKFW6X/h+vzul4vuvkjaV23Wktg4E
         N67SrSeYqeSzjMfBTVGLLXEPsbbLluHtaifp0ivKbYs/0H68s9SCte5f00fau0Xce8KE
         BUJFhutFMWxu38ZzNeURtn00L8YzeOT/apycKS/7v3yovFPoL7Z/tEKUtlmKHRhycbKA
         5U6rkdJNGuisC3SrSlBDME1fakUF/s0SFwNxVsAjh2DkabIHcNrRfuTUQLRtLOIRraCk
         TLhOudND8V2fd/GbLIwmMt4c0CRgo1vggewrQJ02OGeMlNWq+ic3yXvWEXF3qA/64WRN
         aohQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144470; x=1796749270;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mIc0eBS/PJN5Q/m4uybFAw2bCcYMJ3EAZaRtQlMHxBU=;
        b=qIfc2jBZHvoCe2kM7uoKFm0P8V/QRwah/yZ+GqyFCdhwKSs8BB13tH+AsY+Y//IDp9
         Nor3ZkpkRawNW9I8jqNM2NmZfXnu34xkPa/skemUstkFa1KccnmErlC2PTPqPGu+UyPN
         WugKuw5jzwK8CTYP4HrxiEnVVt/KvCml6W7vRwrj82Aw87X/FXWy+0yGmLrnAJyU6+PD
         Oo5p4xihuh9fqyWzQsJilHZhWLWHIz1FlFGbh790oSN+RdjM1OyiguCPT6gEWpQ1plNF
         kWj9Xg+zempv5ZnQvS/b2JACiTPRsyD+E6bUe+JM93cX6xXMXk+KGe8iCIgZZoidYVnL
         vfrA==
X-Forwarded-Encrypted: i=1; AL+hErERuvfaZfTUK7knKeTlrRRQzbyVQ6U5BxBlbkUWzT5x1UAECzPOP6zmEbf0xWyXk95e0fKy5Xm81iEu5qg=@vger.kernel.org
X-Gm-Message-State: APuU4Z83fTu8Mku8K30ph3DWBZ23e4vfvNatPJKyCYHH+9KGuRipw63t
	h2VYqeqkKuqe2CACb5Aq3lfzkXIbdnGPW7GKz1dlmNwYD/H41+oO/agJhpltMIlUqTf6jEyqBtN
	ppvEjKLpsyP5upu/jvTYJqVwJU44eGQbSgQ==
X-Gm-Gg: AZFdTZcLbLh5MyjRwTL77slXfalvS2vrg3oQSKnTi9jZF/Sk0k6yZUIp7DMlGm3Q113
	rgKe/tFoowlnfM1R4/9BZapPyipRu1pyjHr+cdI2FXcOcpfBDrDstcbizkHlasZC2qIWCxPijrb
	qrFFMKduu8os23npq3GUCxwTwUrqQKpKfTqHtUE+8Itcf8FZ3qLAhse7IBW60hbPJBJl6qnRxg0
	dYqtS7LlO7Tw7/7VE99utf8QsSFuQEpHI+qhzClRXRKsePG+TGiElC/aj+tmcLVZgOysmFkGQjA
	dBHt+Qi4YDYEr1EL8xWeTwrvZrNBnLd1xIEoMkAwQww/0b/53eSWzS6cNPKpwSiTL6yB/tGVqPl
	920DT6lRZOIixmCtducL3s5z3Onwkp8der1fhdy9wQaBlzRA3RjeqBJoFGWe7TA/WD+drfpudVu
	qwvojQgrj7j6FZZwjJhc+GQaQAAstFnR8SYthuaF4ArYHaMVuDijNpYrhTdImiIsUb3v0KhNW/m
	sPcNjqnXQ7nSHifsI1og+V0WgtEGdZpSgPNO8WvvBGb3/PNLxB7qKi2/STqiXo6bPNxLT2M
X-Received: by 2002:a05:6512:318d:b0:5bf:d00a:b6c0 with SMTP id
 2adb3069b0e04-5c1bc78eb99mr14792424e87.3.1796144469975; Tue, 01 Dec 2026
 09:01:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107-rust-bindgen-workaround-v2-1-a97b7a956eca@weissschuh.net>
In-Reply-To: <20261107-rust-bindgen-workaround-v2-1-a97b7a956eca@weissschuh.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 18:00:58 +0100
X-Gm-Features: Aa3M54qxBbUR21FpUlY_qgRNAZGIB_u6Zftsn5YK7KUeUeunGGFIpBGjG1s8cUc
Message-ID: <CANiq72nRiA5pHu46rp4B-d8B8UM_HB03TLODGPsoX4OUNRFmuA@mail.gmail.com>
Subject: Re: [PATCH v2] compiler_types: drop the Rust bindgen workaround for BTF_TYPE_TAG()
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 7, 2026 at 3:46=E2=80=AFAM Thomas Wei=C3=9Fschuh <linux@weisssc=
huh.net> wrote:
>
> The referenced bug was fixed back in bindgen v0.61.0.
> As the current minimal supported version of bindgen in the kernel is
> v0.71.1 the workaround is not necessary anymore.
>
> Drop the workaround.
>
> Signed-off-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>

Applied to `rust-next` -- thanks everyone!

Cheers,
Miguel
