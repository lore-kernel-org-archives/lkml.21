Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796406574;
	b=Z2PfsqFLN9iQxctB5QjsBCDzxeh/Gy+/XqX6yt92hOVXWSb9Kbc64g4O0A7towc/PCbS
	 d35N5n9d4DOY6sKS3SjcAErlYD+5hMD/KG2n7pgEY75S6rzz5KerW9C0xMJAAjnpgkW4O
	 vHFgJPdIq1/Rqqiaye5ZC+1Sw1ftYZs5GrPwTcuacL7XwlvUzvb1fd+QKfn4T4ws1WzdS
	 5KJZPlNugOqrViJPVgtqA7kBTtuJrQSa8y6UxcvmSwPhNHUbLXw3r9zccnvq7wg+tkt2W
	 JY/2JNFwAf3zw6tyLug40aDExQTs1o/a56GszwkbDPZh43McQUVgFgQVbLRL2LMf8DQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XCRu0nXI8SqPuYr9H93x4ZR+OjBi6mqohdApUnOCowo=;
	b=I2OoLswO8WT9QEud4tew21uaIj1Opk3TZScp1yh+DYTT2NNR2JYV1r81BxyPQIAKrInV
	 f/ovu/ONsnjo8fn4opigSNS19yw5lYpiKbOfWMH8vMvP72rEOTVvhLdxz2z4X36iInUnS
	 xqD2cfso82Zonl1dwJYqAhds14sszvMlNuEYLThMQwaSDK0JNdSidWbCYw4aHgVRuesy3
	 OiMEsZA2bIwcg65m7SfwRriQPoQs5AIdV3OPk88QNJPdMkCDggqVEtfdQ638sSqi8uyTE
	 2hAnTdLPI+kPvpgfzE7htdwxBBn75y8k3T8JNu1wWE7/rFjQnkUI9d1Ih51Gz3oDjvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JRIyu6Yr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F47606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F47606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JRIyu6Yr
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a018493d57so415e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 09:49:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796406572; cv=none;
        d=google.com; s=arc-20260327;
        b=L8dubaWM7v4UZSH99N0/9y7GqSJ5GEO9B3jg+g6bT6nj1UKMtveBA65H4dbFj7mnHa
         xwywQcJkPzT/dsH+3zy3Q0EWIegxDYNb+DhiAnbaOqQuVzAjw8+SAhT//c0KZP3b6ow2
         pVYbzO8I6Qpho6DOpoELVAvKbEure4z976GUqyMphjWYqdEIcANKVChIY5pMWDPhFPm+
         87pheQnxAnq7w0IB0Vo2072xJQ7w8gcgDZtlCDlmPWWjqykev+EnV+QwmGYVaBCwOWi1
         Dw0TCMZg+TiWwLayJq4HOolRW/mUfO2pWw+xFbqK28kbV6AezOpiSMUIlnK4R5Xr/Rk+
         uyPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XCRu0nXI8SqPuYr9H93x4ZR+OjBi6mqohdApUnOCowo=;
        fh=c/e4r9pNguXw6F8F/ijJxbPglqitouLxHC0TJc5ej8s=;
        b=pqlwJ/aELEixzQSMFFLMq5+UoWEx1iB9YrbU/Rb6b1R6CjUPSiS4EDlXibCDc8OKLw
         lCNvfMLYjcqNy4A6/dCOTU74TLOf1lWV2yo1JOAXtOh5kQ/7U5V+0Xh7WcGRHhhr1waq
         5X5rOOWOMWbZpeJoUxNURFfKMrhxmitTTGusGEXX7kVT6AQM0NNRs50l5bLAZlQRtmCc
         X2CevbsvCeqztpGovFHBygDRxSqx51NZLMI5OVrOuMkeLpxUJCf/v2aNjdXjczLDVps1
         YWlq4KtH9qI33E+U1yS2gxGB6YTJhZmzLYZ/yxVyeebvz/RLnLd8CQyggLGo+Td5w19B
         39VQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796406572; x=1797011372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XCRu0nXI8SqPuYr9H93x4ZR+OjBi6mqohdApUnOCowo=;
        b=JRIyu6YrZJiGvngni13OsVWWGAEw7httbUqk3fPMeW3sEHD8YvMXqhCuYlNIMndRRA
         t047jut8vrZQm7ul5mt2PgoCHyQvx7cNhD1AW3WeKIN1PSVdLrixp001JSQw++4s/haq
         YvmTZyvWl/muS5y9SOQkDFLqBEXSStxFle5prJjy72NYNGlO9qvptUdFVMJQ42mffsiz
         FEXV9aHYY4I3i0og7rvBgCEnuqdOkAbhnz1U2UlgSkqgcEvsN2bS1Bltee/jQUb6iN3c
         wQfJie/vT8GALDjve4RsJikM6qc90qpjNNbYRWf3Fn27r/VUCzhwsiEB26tyKoMd7cN7
         XRig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406572; x=1797011372;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XCRu0nXI8SqPuYr9H93x4ZR+OjBi6mqohdApUnOCowo=;
        b=t/nxE9XtRJ+QAXp0sAVWyUV0oGbnrUdpvCq/h2PFRE0+TExDibwtzYX3GJPDwirvWl
         lrboL4ngctRbs9PDP+/WWxUUgA4yCeDEMZvzI7XLyZKg9lQ4wuVt68sZfGwWNM3zsrcm
         Z4a5aZ5BWBt1VoPQbETkmg3V5+cn4Rt+XFkaUgVpRV+SMZun4ycy6vGtwsNHH1suWhn2
         8plDjQxwezolIkLuxVHWfCWM+CqQvfM7GC+jx08slr42ThCfgNGaIHNCD+SoJR7gmCEs
         e0n9j9bzuI+L8pH2jsPxpRV/HJNYB7RdgxYg5DdPopIbv1d1hjtzxVyK/W5ffMOehp5H
         ZXNA==
X-Forwarded-Encrypted: i=1; AL+hErFuYiHpu7stAh7O7ivG4q5nOchMkDhj0ncxmG7qiBlEuatZH9WZiIqAM1fwFGThBHF0xWa56JDOHb4FeEc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zae391xQGC0B8xxmFx+DAuLR36EiIM8t1bdRazpTwa/zT34Rj
	v/ZnW6Lzr+Wu7mx8AQ/wDFqpSdddUS7OQdBR7w4JPi31oJCBVVD5z6sQJ+TOC+xLV7ER/szTiLv
	JqdVb2n/023DxrFgu4jqE0LOxetBFoZvZStA7fzhI
X-Gm-Gg: AZFdTZd4aCHCebIlpPi8SGdsv+KNW6dPjvgi1NxSoVVJwyOqpYucluqvqY0xo6r8xIf
	JaFc90+F18Y2QNNJtaONSaUOfVMxE17JEUe+anDhF+40iR5gWDp/UVIRAU8A5cQs11tISmGzCeF
	7YBRjJg9KY0wxp0411NleDrKzprG0iPCAGOuc/1+xl5BdZBcbUb38mGx29NwTujxXtUrDR25gmw
	vg6sRGnZNtSILZ9t7EL0GHbqUMU2mqFxRpeaOIVi0as3txYudkVi3pKQ+oiWadmY4Ih5FWexAqc
	McyUi96jMQ1Ikqi0vcgrloXRs3oEbUWE4A7/9V1FdYStZPCqg1zXuEWLHy38ZJBjsXnh1Pk+uV3
	Kljy74nwi7yH+6HSMp48VBJyLt4ofF/NtwI087kTkkR+cb8v8FWJNPIwHxPLnh0TdldGuxpew/4
	Iw2GT4ObzJBYZf1A==
X-Received: by 2002:a05:600c:56ca:b0:4a1:fb0b:1c9c with SMTP id
 5b1f17b1804b1-4bbf108d33amr52105e9.10.1796406571657; Fri, 04 Dec 2026
 09:49:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-feat-udmabuf-huge-pfnmap-v3-0-144cc7a48f09@linux.dev> <20261201-feat-udmabuf-huge-pfnmap-v3-3-144cc7a48f09@linux.dev>
In-Reply-To: <20261201-feat-udmabuf-huge-pfnmap-v3-3-144cc7a48f09@linux.dev>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Fri, 4 Dec 2026 09:49:19 -0800
X-Gm-Features: Aa3M54oC24xvby_64ZhLriKOADafRpMPkrBTO3C0oOodL6DPGGJjjUnl0zp6pgY
Message-ID: <CABdmKX3RoRrL25TLedNf-y6J3kVrSm6ppho1_t0zPSGGzx98hQ@mail.gmail.com>
Subject: Re: [PATCH v3 3/3] selftests/udmabuf: test mapping a huge page backed udmabuf
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Gerd Hoffmann <kraxel@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Shuah Khan <shuah@kernel.org>, 
	=?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
	Philip Yang <Philip.Yang@amd.com>, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Natalie Vock <nat@pixelcluster.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:16=E2=80=AFAM Qiliang Yuan <qiliang.yuan@linux.dev=
> wrote:
>
> udmabuf maps the ranges of a buffer that are backed by huge pages with
> PMDs, provided the mapping covers whole PMDs at an aligned address.
>
> The existing tests of huge page backed buffers only map a few pages, so
> they never get a PMD mapping or check what is read through one.
>
> Map a udmabuf of 8 huge pages, sized from hpage_pmd_size and the hugetlb
> page size so that it also fits 16 KiB and 64 KiB base pages, and read
> back what was written to the memfd, with a different pattern in each
> huge page: through a mapping of the whole buffer, which must be PMD
> aligned for a 64-bit task when THP support is built in, through a
> mapping at an unaligned offset, from a forked child that inherits the
> mapping of the whole buffer, through a buffer that starts one page into
> the memfd so that only PTEs can map it, and next to a mapped PMD after
> THP was disabled for the mapping with MADV_NOHUGEPAGE.
>
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>

Reviewed-by: T.J. Mercier <tjmercier@google.com>
