Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796072882;
	b=QAAT11hd4oBlWYq2XHURgrLdLeKZiq1eITE/fMtuq6k4qvtbPyLaK7nmD+uDdWolEMuv
	 V9fTuJtjcWU02DLF186RlwSowwClCLQLL7PO5VwT/LGXKYFIge98Xd/0gr2Zq90BSqIeK
	 sSI3P7IHh4aOFep/C7Af0bAh4ciC5fMK9mLLPUNBQdxRv1ZfrMjkbiBNfd/pvIcXBnv3N
	 Ugj+6rvCXVnQVQFUbmmzHSNNUxSXvy16qZD3hrRAGcSB99v714CEe4y3rBcPX1MahIZpu
	 fMfHKly2ecQjhDQLa6BcWxMG9rN63qyCLKrQuSPUM8CMWlxinN96hE+ZX5f6jHdbUZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=46O2kPOMdEyF2BOXKDrlL0s9zgQga3MCJF0UK/NHk8w=;
	b=wQ10/LBaTVZRhwAnBMZz/CB+NUnryl61YUf5TUfHiU5ZiIRaKb5xQF7gS840v8ntjQPU
	 eWLQBxYlosj2x/3IqrZ5jdjOq4rPrXrnvv7FuIJ8dfzlghtZor5CGoHW2bkKBIvgYiCXS
	 +LMVXrpZqxCceG5r6k6nZu3moTENCpSFOOaoiH1yoc28Xzo1t+pbbhRdW4F/hLgH5aJO/
	 zZtHi0Rec9XY9f1jXSmuYhBQ+9rFs8EwgIireWeVFqBEe4l6OsIVSzezU6jCmW4SceNx3
	 SBAkvUjDVZWCwf81JInMf6O77UAlxh2J4fN4J9cu9KTChKMbW4SBHmIbLuWPUR2uu7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="S38F09d/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9782E606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9782E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S38F09d/
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9210f2622ccso118558726d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:08:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796072880; cv=none;
        d=google.com; s=arc-20260327;
        b=O0UB0J0bzfUa2jT9A0qonMlT4Yzf35NIHlgu39EqZP8PxABxER9DYI8lI18ExeowYs
         Xec47ygbjanTftiqn0q5naQQTXmdmG0Qsjaa6kZpg55IkoBZwL3oEfDYES3Vo812cHE3
         CDoFW3jUmKN3uscP8seGANoOwwijhc/dQ52m3FVDZqrc9al0oLstUrgaF2FwljqUgptM
         L7VryrNxlv4YD0iUMBawN+cRjx2YArxS79kftDfQd4IB43cNnZrM/ys+JNBCl/qTEv7t
         bUJxnMbRZ5ZhpLn1H9QuiLt3KbKD8Snz6zWWF0UQixMGZk+BshZAx7/ApN9qN2BF1E9z
         qm9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=46O2kPOMdEyF2BOXKDrlL0s9zgQga3MCJF0UK/NHk8w=;
        fh=YJdQt6dffgdFTS9zZhb0LuL8SnSWk1QY51NWdUSXdKs=;
        b=lLKYqobUvmtmwkkRWXDq+AJlBQqZ7hdSJH+U1FwijgQIjxnPkowNzzXsOBRCvbuyAI
         YmtdOYktXCAaosA/3R5zxWjCNUnfW4UVb/sDk1n/P9XDHA23gO4P0u95anuRLAqlNK3F
         0HOyQn5vPoYGGp9xtBz+QRCLmjVQB+5Am0bh2EiyVCe2IoK81ttwYCitARfm8PIg7jx3
         rltkUTCEgdB5X4nUZz7E8Uf5UIm1rxxs+ACs48PNT1hyt4c63brX1aOrBh1nF/gl0T3U
         GZ4l9aUKQH4Fc0oEL3d7FFX4wUZzHBD1smvZ2/hGsfX62EylLHaf5jyuDrygJnEzZy8W
         VXkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796072880; x=1796677680; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=46O2kPOMdEyF2BOXKDrlL0s9zgQga3MCJF0UK/NHk8w=;
        b=S38F09d/1aCUab4nKko8ocfu0ACfhndhbHmo59I9TuyFGKTrQKFlebyG/21OaLBcc4
         w2azapCa7rzWPaPP/N5Zwir76OXw/nIOsFYBZbnN2AOpDLvt4WliPSyj07NegF0U0LAU
         WA4GI287Bfv6eJjFR7Jtik/RRTDEs2lsICdukUWoJWUDBOGxWMbZ5oqmavCRzNZRS8BS
         MpYw5mAx59E4enITOQopu2Rbv12z7fCGynKkvdQbheqMPZL6YHrBy2PrYm187IfUCRuB
         eEYNzMregeFkmTuE9DEocYDlmgkXp2ubEW+uk4z3U8sAN3i+dNgXQ1ylthNyKZ4J3x6O
         PV7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796072880; x=1796677680;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=46O2kPOMdEyF2BOXKDrlL0s9zgQga3MCJF0UK/NHk8w=;
        b=owXbtT59lMgCeXUKuz32iLLznsa8o5XkyfVPeyoiIvWCL9MIuFb4dlMUYmWPkB6C8v
         rULyIzjX1hv4zuXvq7cpswsx9G8M58Kr/SrEnpKK73oMp1z31qzXTWqBeSAKnpro4zgl
         85nlja9MwRm52Ds3650YojDZTUyT9DyTGRuQoKwbf2HlyoYzd4J3u6nDOf14utxQsHNY
         bU1oRFWxEYqs5Hpovx6vS0ryqOCkSi1nvKA6b/ESe1iWDMZXnJtvy5cZvRnL3mRM/Q2L
         QjT4v+rSs6anjzTKyjw52OARHratka/RBBe96gw+sv+09YXr3cgU0kR1Rh6JsPSc+Vis
         IbnA==
X-Forwarded-Encrypted: i=1; AL+hErGXoZmj3jmrn+VIDSDKaXmMj81N+I5Ij9GODbDEH0E7bCRdklrP6+doOHJ3sHRL17RNB0ptTVHwmVKVR/U=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dCvZRHyw1hKTvp/4wccen1ARRZpw7Wj7B5v/MlfJAPwqdeC6x
	PFu2P/bi/opQO+07EfwVgQsut4f6mtFs2GSNy9X6L7/skRZL+BQt83GYDMJG6Qbu+qsRRVDeGv+
	hVvjFpOLNmJwsYXVDDn5MiEo9m2uekR6w/i5HwAXh
X-Gm-Gg: AZFdTZcaj34BuZuCs+FTH8eOTXsGbPBxR9v+N/R5Pj4knaOSHXHE5hCGbImpJztjtXG
	dKGgMbW3n+FajsTflxPvMyXfYYXm4U325Yco+Y7iQ7zpXZRrI3QJm6DK/uTyGa2jQhHQAD0Uo+s
	VKZxG0BBj3q/34nED9T39+RLydxeDuvKTJzUP/5aJ2sAoiXq6f/Rn7h/OOOYce+ppEeU9BoDbe4
	oOntlKupJLGIgzsO09E0MYPuWCqpQBG6m802jHqjWnjASkMge16HjLec7R6pIS9ZsWU3/2r/ZfV
	9h1zRPDYxfUfGUCQKnAFafI0sY/6gjjFHOgHC/lHHAE78DwNM3C08KvglAiWHqMPpLttIyD8Nfv
	fhyFuhaZr1rXr3b7YeTLRo3BR7kVwvxRFeCFVbgH05ZYmIy3iuLxsNqizGiy+JAc+k4LTAw==
X-Received: by 2002:a05:6214:2267:b0:921:7897:3cc3 with SMTP id
 6a1803df08f44-92178973d03mr385645706d6.57.1796072879699; Mon, 30 Nov 2026
 13:07:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118193921.683813-1-elsk@google.com> <74682668f673185570e7ea4be4b73c01@perches.com>
In-Reply-To: <74682668f673185570e7ea4be4b73c01@perches.com>
From: "Hong, Yifan" <elsk@google.com>
Date: Mon, 30 Nov 2026 13:07:23 -0800
X-Gm-Features: Aa3M54oGobrIVwpP3MfnG14fcjxxHDOK_4OFIE3IaN2nXf38DqhBfSTIyLjp6Rk
Message-ID: <CAABy=s26oOTsR-QQ-8Xrq4m5_hm65SWrc=0gbxvtQsdeLJKSxQ@mail.gmail.com>
Subject: Re: [PATCH v2] checkpatch: externalize function-like type macros
To: Joe Perches <joe@perches.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Andy Whitcroft <apw@canonical.com>, 
	kernel-team@android.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 12:17=E2=80=AFPM Joe Perches <joe@perches.com> wrot=
e:
>
> On 2026-11-18 11:39, HONG Yifan wrote:
>
> > Following scripts/const_structs.checkpatch in commit bf1fa1dae68e
> > ("checkpatch: externalize the structs that should be const"), read
> > additional function-like type macro names from a new companion file
> > scripts/type_macros.checkpatch into $type_macros (named to mirror
> > $const_structs/$conststructsfile and initialized with the built-in
> > typeof and __typeof__ keywords) and use $type_macros in $NonptrType and
> > $NonptrTypeWithAttr.
>
> Yes like this.
>
> I'll test it before i ack it tomorrow.
>
> Thanks,  Joe

Hi Joe, just a gentle ping in case this falls off from your list. Did
you have a chance to try out the patch? Thanks for your time!
