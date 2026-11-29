Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795915967;
	b=qqFIOX7pY3sriQYed5i//mdYTxbEc/93pNiozqwKz0qBQUyjugS9zL5REOVYAC8ZkehN
	 uSoKG3sLki3QWZJ/rp2G6onl8/lZsJ39BcHrizDUvbH2gmOh35ejswxtqpjhZTL1F+BCc
	 MqbN42NGs9j/PTN+vh6qBQHTNfumpB7zXoi91tNkL0jyvs4HqSX0fHX2Ce2/BuSymvI1D
	 3QMyU3hxkBuLaobfHsfxaPq+dH76QllOBbSSFXk55AvluT0THW3W2lFlzArWzy2h/ljlt
	 6cgET1HxRG2ZRlr8jnPVhOugiWZheuF5y1eHe0BTt6pH2Y24WmVVGqUOep8GO564kMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795915967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:Cc:
	 Subject:X-Mailer:References:In-Reply-To;
	bh=IY46P71qRGvTH8Ud7YMYa6FM6oIXX7bDQT0YWHgiAWE=;
	b=3/+fDJQ501I57/Xss2sdEMtDHJMhNfzQcMy4mOGxEkLkO8uBbTQkkOVoArsskP1tC16y
	 4mEz0D0m4zlYNe3pSTrYZoVOZRz0MwakedJe5RipoxWlbGVrIvlALI/mVq4vDCpMR3UYJ
	 vTkLfa+u1EMXHYRIABb1Fi0Z7IJ44caY7dtoYoq/Qv8S3rHdZofPZ1fy2q3K/uPYs/5BI
	 gluDOl9ML/68XVPVAW+nOJ9vfHQLn9rm2QBWY0aUPk6a5y+MkEHiAGZliL/ydnbPwiP55
	 9J4SjtDz+3JrRe/BkLPp2wvPg8x4qGmqBQkGCJn3Wqt4f+6Z6tvrgll5UH/NLo032ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+kv8I8h;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC65606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC65606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+kv8I8h
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3ac9f49b984so5138665a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795915966; x=1796520766; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IY46P71qRGvTH8Ud7YMYa6FM6oIXX7bDQT0YWHgiAWE=;
        b=C+kv8I8he3NevUPqtwS0bG2/yq1afKOAVfKuuUt5+JkM95iUhXpqE1K/YwFxhCUAYk
         4u/5X+z4JCzsXNI7kmza+9DA2XRloupzCp/fLf+MvBQIbtS02ObfQxsIWH+BeGS9L50S
         4zlP1pVrk//ga/91/29od7jI91XCV4xI5BF6Byxuyt2sZnqhswt9dv/j08BRSMIVQnCW
         SqlWIags/xjEgDnVfl5jn6n5FeGUCQh+kmPXkpkskIWUyzh/90+VdsH+WWI1R2pjNRha
         WBNVhVaVVUA+xJHia8fp0I9nRnOjuAh3zQtW51ln9rrXaspZmIVakyXQMUg5PLRu2JZO
         kIjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795915966; x=1796520766;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IY46P71qRGvTH8Ud7YMYa6FM6oIXX7bDQT0YWHgiAWE=;
        b=oxSa3oloOtBrfOnX3+a3WHX8V5Hs/8XQeW3gJ5Tn9VPaGlsDhT4v9+pbLyzH0Lqme7
         P3kpFReKj2ReROyv7GgO0aGVP85ro7pwE88zn3spgDvERIA83pA2jeqQ6nF/wfnTMuT7
         r6Pl7L4ftwj36w1bMm67H5EdTuusg6WBOm1jIKzyDhzkRNMnvEeRjJVYKKRn6lfoeF41
         E2b1hEa78+Ie8W/yPwr5fWQ+3AWOUWC16AHRyI0s4zvASKVk4RHitD8SLVFSOe2ZXkdk
         JKqsihHK2HOS9p4Dz3IX+VeyHQqLbv5ySsk6zMtGMLMRqF4RQ1ko3qTKj22IMUvs8FTs
         Qwuw==
X-Gm-Message-State: APuU4Z9Q6jGwhmLULIyPsBq07Z4VocOMvMGO1F8lN1mWRgKQ4sa33uBK
	LlqheyeVa7FomVXBxJ8EZyFmWAvbTqNwlW3WMaVf3ttpwg1MTVEhPpto
X-Gm-Gg: AZFdTZfmOFhgiP+P9IBATkQJVKHejjITzndF+nXU5Uk6NXl6vY5o9CSqDLYGnrEnIRV
	XO1irkSi6EqyCrgBdF710CRpt08U0iuMEU7/gw10MysD8WDmzar73c2QKh1l/+4yC3sqcGt16Ce
	ToSPH9eXjyFGp3SL36+XVnd79BgxzgJU83+yf3yqsZQdznJSbxxRU441jl8R+G+Yq+JQ0os7IvY
	Mb8DqmzMfQ2hyzA/RNd67aWgFdjRBX6fHrjOKucM2HnzusSAMZhyq4SHxcSyds3VdPZlF+LVQFw
	0FuqblzwW8udIyXgbzv9OQp+AhXJ4Pya3v4BzBv0586mE4Neaoe/A2CNgdOejFrYEdyY+Ie6uLH
	Ch61UP6T72ULoimUihFIfU4Z4ALLnl9HHx/JncZO9zr6fpiFdHQ+tZjjvJzcTLbUrI9cx4RLkuQ
	1A9ZTEyi8ChL93ERB9YaZhwWEVQPBbDuZMO3kgnOAXFiJfhOSXtrCvDgiRhIJ54wyoNeLT2oDyQ
	0L+M5MwIIM7mpXWZj/yw6gMVNSnKmxPHDJKu8LHP6JXrcM5ya8TuMa1M8b6w2WLjx/PV/pYzn83
	IFmWDroVx/9XidaDp+ETeAdwWyTiqpro0xQtSDDKDP74id9eSUc8S6yVBtywVIKYVsf51rk=
X-Received: by 2002:a17:90a:e70c:b0:3a0:d7f2:5a58 with SMTP id 98e67ed59e1d1-3b41c7bc5a5mr20924138a91.3.1795915966234;
        Sat, 28 Nov 2026 17:32:46 -0800 (PST)
Received: from localhost (61-245-143-184.3df58f.per.nbn.aussiebb.net. [61.245.143.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b48b41928esm35953555a91.9.2026.11.28.17.32.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 17:32:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 29 Nov 2026 09:32:38 +0800
Message-Id: <DN7B2PKZDT3G.1I3G9XA75R5O0@gmail.com>
From: "Nick Dowsett" <nick42d@gmail.com>
To: "Armin Wolf" <W_Armin@gmx.de>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun
 Feng" <boqun@kernel.org>, "Gary Guo" <gary@garyguo.net>,
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, "Benno Lossin"
 <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Trevor Gross" <tmgross@umich.edu>, "Danilo
 Krummrich" <dakr@kernel.org>, "Daniel Almeida"
 <daniel.almeida@collabora.com>, "Tamir Duberstein" <tamird@kernel.org>,
 "Alexandre Courbot" <acourbot@nvidia.com>, =?utf-8?q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>
Cc: <linux-kernel@vger.kernel.org>, <rust-for-linux@vger.kernel.org>,
 <platform-driver-x86@vger.kernel.org>
Subject: Re: [PATCH v2 3/4] rust: wmi: add Driver trait, Adapter and
 implement RegistrationOps
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261127-rust-wmi-v2-0-5bfafabd6a6e@gmail.com>
 <20261127-rust-wmi-v2-3-5bfafabd6a6e@gmail.com>
 <e622b541-49fd-48ce-87dd-62cb94f8f068@gmx.de>
In-Reply-To: <e622b541-49fd-48ce-87dd-62cb94f8f068@gmx.de>

Hi Armin,

Thanks for taking a look.=20

>> +// SAFETY: It's always valid to unregister a registered `wmi_driver`.
>> +unsafe impl<T: Driver> driver::RegistrationOps for Adapter<T> {
>> +    unsafe fn register(
>> +        reg: &Opaque<Self::DriverType>,
>> +        name: &'static CStr,
>> +        module: &'static ThisModule,
>> +    ) -> Result {
>> +        // SAFETY:
>> +        // - It's safe to set the fields of `wmi_driver` on initializat=
ion.
>> +        // - All set fields meet the invariants of `wmi_driver`.
>> +        unsafe {
>> +            // SAFETY: `name` is valid for the static lifetime.
>> +            (*reg.get()).driver.name =3D name.as_char_ptr();
>
> Hi,
>
> can drivers set driver.probe_type =3D PROBE_PREFER_ASYNCHRONOUS? If no th=
en please
> set it here is possible.
>
> Thanks,
> Armin Wolf

At the moment I didn't wrap `probe_type` from `driver.h` so drivers are
not able to set this themselves. If I can confirm it's OK to use
`PROBE_PREFER_ASYNCHRONOUS` for the reference Clevo driver are you OK if
this is hardcoded here for now? If a future consumer of the binding has
this requirement they could add a new associated const to `wmi::Driver`
defaulting to 'prefer asynchronous' in line with the recommendation from
the wmi subsystem docs.=20

Cheers Nick
