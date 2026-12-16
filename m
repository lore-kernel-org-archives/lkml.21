Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401086;
	b=ubuvafvFTbcUaqINSdUzwfMvZORNPnrdupZE37P7HBuf4Q9+qDTsrwG5hnxOWywbkHWQ
	 GGcFObU5qDlkTCrkMjuQG/CaO1+oQiuze33+4xLisJ+6+tI7gBAkCop1rkwDEeEXLPh4d
	 /LpmiUq7s8QIKnD6K1COI1k2+etXtWJwdMLoWljVDhqpggHHx5Bb9SfelDETLp+UvUN/K
	 4RSnzINPb9V9uqcWr3UrTO5tpu/0gS6COmPUh8kSkMhl5Xlc/yyeNdCeRODwP4DMG3Afa
	 JIkVygNSqYtJdbEHuAnLyKCW/mQuuOTR/c7SEubSvHWyg2F5xGonvEW5xtJ4ZOM49/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type;
	bh=rns+dvTayDJZ7st7Opy2aHaSyY3M5uXKgnM82X8Rlh4=;
	b=tbr7eopahKy8kmszbIP+odIt4lNBGsf7Vh7WZ9FmkvRZuD+EWHaHoEg45NLGf406r1Vb
	 gQUyr/P6nOEOA48JK094LQFdhvrNSy0zXevpxRjvccPm4/arP17A1L+U7D6Ok8Huk4TPL
	 m2IBV6rFGHqiQSK84kaZprK5G7+8GWtZhFX2ZfGAtOrmCSxbgegpBwwhASJmM3JYavkod
	 xA/dWjH+SW/uooEM70AP+hjckipVC6D7v+P1zri3ovqQk6AsIwMNwmF9MCmglpe8fIfkh
	 H6YPVIbYKH0TO9IyW9oL2iDwqXjC4h2/gUz+JuZ7juhAMguCt2yal67n7Im0wHNphfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RRXlIfEg;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78F9E606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78F9E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RRXlIfEg
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so2542418a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797401085; x=1798005885; darn=vger.kernel.org;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rns+dvTayDJZ7st7Opy2aHaSyY3M5uXKgnM82X8Rlh4=;
        b=RRXlIfEgQ9GRYOweImLBxy3ePTiWtaJ83qDS6rBVDXMSHChEWH/OStx0jkh4Q7fJbZ
         7rEr6ooPGTnUqI7ReOb8ZydrVX3osiO9Fry3iYUnA1UxKtKESaU2uLAALjDVgOtzqWhV
         hcx0U8Zphcp3uZms389Ie1S3ndnrzYqJd7ggKSStnohoHMQVRtmCHnnxsAzARDDlvKt6
         7A6ORwjqCsBSXX0SCeE0b73qyFEMZaQo8266K8e+pHX2INSwb4K84mlsBa1QLkUsc7O+
         ErhD5B/ELlIafbmkSSVdVK0vmsutgir+fslvARQlWe6JyHROiBForhKPkpgqbdSIIsCw
         m0Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401085; x=1798005885;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rns+dvTayDJZ7st7Opy2aHaSyY3M5uXKgnM82X8Rlh4=;
        b=pNj4C1QD2beXUpN+AmmnGalB8+2heaxyqrCUh/Ajrfj8nSSn3IJ0S2o7drD//Xdcia
         0m+JXF318UuWffza8gpnmNh5HfECjJTwbKxZtdcvlYkBfMhhcgx9rUCI7Pi4z8E0InLH
         qOQreoilBPN43JpBwtYOvtFMGz9Q/6EdXOJDUdoNXaGNp2+5+5xmaebuzjxnkpK3WbKI
         7SWe+ov+MY+wjAOzfcJ05AtnOl48rINNUBgde9DL9f8lLy+c1Nlxoo7jPqi6NHuDi7/6
         +9z0WxOegf2EZ0Ahq2snzMupzvfKL5VgjrByG+aI0bdKou+5Gti14X2Vcuak+sGRmufJ
         0t9A==
X-Forwarded-Encrypted: i=1; AL+hErEK80EFolqlY0PAdB7XK07rtI2PH7qHxNZRhYofWP4Zk6Ho4bxdeb53KhoEUfFXYPkbHu8xtXGgNu5Im2o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGk6Q8N0DgrtCLn8Hspjjb+c351MKSP4RdpgjVOQolsdQP5rjP
	b58zXtW4qCkm2chWhG0aaVYkeiv7NuVYLoGF2rLBGxF+MZI9F2rWBTILqCNeSsYSCT8=
X-Gm-Gg: AZFdTZf08hiEoyvLpRc9sf7RD65aw8jBVNwrYXGkBCzVWQF2Bf2WXVyz9J2Lji6AxYq
	U1dQSvq2CJT9GfooX3ve6KeoFEqMBq03Lbg37I+ECViWILOr7wA30/7ZICvfvjWDtzBa1X81Fn7
	BLoNtq+SdHwT3Hn+tQg5uml8GJrKsqYlnMrZcbVUrjPKD6vljIxr+P0MLEqqKu4k6oBRLWgygfC
	S56Cav9+VFHG8o0Yw3E/fy0ImMluQLflMxZy80WPEmfByMV1PvUzO7vnGC1lSU2ebruu+zUGV0c
	w2CZ1A5oRB3Un7HS0Ccd5Y4rj/G2f0D1oaApwdMxv4PfIVDKrp7/JjkydvREGH9TRO1mMc9/T5s
	rs4gxCDa4QNcgJl+LXSTGn5oKUMUHlcAPRl2A0Q2n+pK4oIl4G0wLS3U6dwxG2vX/deF6NC7OEC
	177wAXHJWZEvQNZCWTeD6aCnD08nuQNM71EQ2jfNFwux6KhtR2SA8edjgNNfe+yNd1MqAJQxB84
	DEDxS76+Nd+xsanvohRfyXpPcH1KUHWG4AEvpxBHU0Pw9tRzPHEETEapZriS+7XZJ4v/w1EWTBb
	l4enLwR47DeOUhoiJT9sy50R7tikEPpZz5bLr9ZPRGP6Okyq3l358w+ZWcJmelOAHuJJrPJOkjP
	ECa739pJAHTedNieMgLk1MZrqR6e7RrXIdvnd42F9iwh08JkVXSCHgFEmh6EsTt+340ciiDOv
X-Received: by 2002:a05:6402:913:b0:6ba:be00:b9b2 with SMTP id 4fb4d7f45d1cf-6c9652dee8bmr720604a12.10.1797401084770;
        Tue, 15 Dec 2026 22:04:44 -0800 (PST)
Received: from ?IPV6:2a00:12d0:afa3:c01:92cc:e257:77ba:97a1? (2a00-12d0-afa3-c01-92cc-e257-77ba-97a1.ip.tng.de. [2a00:12d0:afa3:c01:92cc:e257:77ba:97a1])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036260e9sm1460315a12.4.2026.12.15.22.04.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 22:04:44 -0800 (PST)
Message-ID: <eef3de2e-6bea-4a7b-9a15-e75928e98367@suse.com>
Date: Wed, 16 Dec 2026 07:04:43 +0100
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
Subject: Re: [PATCH v2 4/8] x86/cacheinfo, mtrr: Skip stop_machine rendezvous
 in cache_ap_online() when MTRRs match
To: Saurabh Singh Sengar <ssengar@linux.microsoft.com>,
 Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: kees@kernel.org, rppt@kernel.org, juri.lelli@redhat.com,
 nik.borisov@suse.com, tglx@kernel.org, vschneid@redhat.com,
 kprateek.nayak@amd.com, vincent.guittot@linaro.org, bp@alien8.de,
 jpoimboe@kernel.org, cgroups@vger.kernel.org, tony.luck@intel.com,
 david@kernel.org, mingo@redhat.com, akpm@linux-foundation.org,
 linux-mm@kvack.org, seanjc@google.com, ljs@kernel.org,
 zhangguopeng@kylinos.cn, dietmar.eggemann@arm.com, mhocko@suse.com,
 vinicius.gomes@intel.com, vbabka@kernel.org, linux-kernel@vger.kernel.org,
 peterz@infradead.org, surenb@google.com, hpa@zytor.com, x86@kernel.org,
 dmatlack@google.com, tim.c.chen@linux.intel.com, kexec@lists.infradead.org,
 pratyush@kernel.org, dave.hansen@linux.intel.com, rostedt@goodmis.org,
 gmonaco@redhat.com, mgorman@suse.de, graf@amazon.com,
 linux-edac@vger.kernel.org, liam@infradead.org, ridong.chen@linux.dev,
 blum@kernel.org, longman@redhat.com, bsegall@google.com,
 srivatsa@csail.mit.edu, jloeser@linux.microsoft.com
References: <20261019011446.834487-1-pasha.tatashin@soleen.com>
 <20261019011446.834487-5-pasha.tatashin@soleen.com>
 <ayGRUUBYSMetB4LM@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
Content-Language: en-US
From: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <ayGRUUBYSMetB4LM@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------3YQDzyr6e1M498LR8heM5hiZ"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------3YQDzyr6e1M498LR8heM5hiZ
Content-Type: multipart/mixed; boundary="------------AxTQDDI3UTwQIFMCZdEx4OIP";
 protected-headers="v1"; hp="clear"
Message-ID: <eef3de2e-6bea-4a7b-9a15-e75928e98367@suse.com>
Date: Wed, 16 Dec 2026 07:04:43 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/8] x86/cacheinfo, mtrr: Skip stop_machine rendezvous
 in cache_ap_online() when MTRRs match
To: Saurabh Singh Sengar <ssengar@linux.microsoft.com>,
 Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: kees@kernel.org, rppt@kernel.org, juri.lelli@redhat.com,
 nik.borisov@suse.com, tglx@kernel.org, vschneid@redhat.com,
 kprateek.nayak@amd.com, vincent.guittot@linaro.org, bp@alien8.de,
 jpoimboe@kernel.org, cgroups@vger.kernel.org, tony.luck@intel.com,
 david@kernel.org, mingo@redhat.com, akpm@linux-foundation.org,
 linux-mm@kvack.org, seanjc@google.com, ljs@kernel.org,
 zhangguopeng@kylinos.cn, dietmar.eggemann@arm.com, mhocko@suse.com,
 vinicius.gomes@intel.com, vbabka@kernel.org, linux-kernel@vger.kernel.org,
 peterz@infradead.org, surenb@google.com, hpa@zytor.com, x86@kernel.org,
 dmatlack@google.com, tim.c.chen@linux.intel.com, kexec@lists.infradead.org,
 pratyush@kernel.org, dave.hansen@linux.intel.com, rostedt@goodmis.org,
 gmonaco@redhat.com, mgorman@suse.de, graf@amazon.com,
 linux-edac@vger.kernel.org, liam@infradead.org, ridong.chen@linux.dev,
 blum@kernel.org, longman@redhat.com, bsegall@google.com,
 srivatsa@csail.mit.edu, jloeser@linux.microsoft.com
References: <20261019011446.834487-1-pasha.tatashin@soleen.com>
 <20261019011446.834487-5-pasha.tatashin@soleen.com>
 <ayGRUUBYSMetB4LM@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
Content-Language: en-US
From: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <ayGRUUBYSMetB4LM@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>

--------------AxTQDDI3UTwQIFMCZdEx4OIP
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMTUuMTIuMjYgMjA6MTMsIFNhdXJhYmggU2luZ2ggU2VuZ2FyIHdyb3RlOg0KPiBPbiBT
dW4sIE9jdCAxOCwgMjAyNiBhdCAwOToxNDo0MlBNIC0wNDAwLCBQYXNoYSBUYXRhc2hpbiB3
cm90ZToNCj4+IER1cmluZyBpbml0aWFsIGJvb3QgKGNhY2hlX2Fwc19pbml0KCkpIGFuZCBh
Y3Jvc3Mgd2FybSBDUFUgb2ZmbGluZS9vbmxpbmUNCj4+IGN5Y2xlcywgdGhlIEFQJ3MgaGFy
ZHdhcmUgTVRSUiBNU1JzIGhhdmUgYWxyZWFkeSBiZWVuIHByb2dyYW1tZWQgdG8gbWF0Y2gN
Cj4+IHRoZSBzYXZlZCBtdHJyX3N0YXRlLiBTdG9wcGluZyBhbGwgb25saW5lIENQVXMgaW4g
c3RvcF9tYWNoaW5lIChhbmQNCj4+IGZsdXNoaW5nIGNhY2hlcyBvbiB0aGUgQVApIHdoZW4g
dGhlIEFQJ3MgTVRSUnMgYWxyZWFkeSBtYXRjaCBtdHJyX3N0YXRlDQo+PiBpcyB1bm5lY2Vz
c2FyeS4NCj4gDQo+IFRoZSBzYW1lIGNoZWNrIGNhbiBoZWxwIGF0IGJvb3QgYXMgd2VsbC4g
T25jZSBhbGwgdGhlIENQVXMgYXJlIHVwLA0KPiBjYWNoZV9hcHNfaW5pdCgpIHN0b3BzIHRo
ZW0gYWxsIHdpdGggc3RvcF9tYWNoaW5lKCksIGFuZCBlYWNoIENQVSBzZXRzDQo+IHVwIGl0
cyBNVFJScyBhbmQgUEFUIGFnYWluIGluIGNhY2hlX2NwdV9pbml0KCkuIFRoYXQgdGFrZXMN
Cj4gY2FjaGVfZGlzYWJsZV9sb2NrLCBzbyB0aGUgQ1BVcyBkbyBpdCBvbmUgYXQgYSB0aW1l
LCBhbmQgZWFjaCBvbmUgbWF5DQo+IGZsdXNoIGl0cyBjYWNoZXMgd2hpbGUgdGhlIG90aGVy
cyB3YWl0LiBXaXRoIDY0MCB2Q1BVcyB0aGF0IGFkZHMgdXAgdG8NCj4gYWJvdXQgNTAgbXMu
DQpJJ2QgcmF0aGVyIGdvIHdpdGggbXkgc2VyaWVzIFsxXSBmb3IgdGhhdCBjYXNlLg0KDQoN
Ckp1ZXJnZW4NCg0KWzFdOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9sa21sLzIwMjYwMTMw
MTEzNjI1LjU5OTMwNS0xLWpncm9zc0BzdXNlLmNvbS8NCg==

--------------AxTQDDI3UTwQIFMCZdEx4OIP--

--------------3YQDzyr6e1M498LR8heM5hiZ
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsiKfsFAwAAAAAACgkQsN6d1ii/Ey/A
qAf8CNoqCqcP6hYPwf6D71kk6alFEZRFDlUcVqDB65RXRbKoGiIKA+tSjqzlPfHglnHiO83TM0+s
iaDQGl+aqk3lJlg6tlq8fLZ4S8cYcSR3afdvcDwR//8aZGBYSbhGuJfRoAJ2BCDah4IwZeQtbQMp
AIWFE7xbqyBAlAqyxSvyROlfGKOzdbPQX5Kj0mEQMdJTR5RV0vfqlD2oKiAtisGeFu46swiJwzP5
RmUbT2lwrRpHi7alLBtYXCAvZjFrhOc4dpWlf59f23AqhPGnSAh4Vx8FoiAUWKH8yy0OW+a8uon7
a1qe8PBCVDExkP6hu1JTZqVPenapzywjO2RwDCDOZA==
=wNYV
-----END PGP SIGNATURE-----

--------------3YQDzyr6e1M498LR8heM5hiZ--
