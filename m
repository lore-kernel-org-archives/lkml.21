Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796973957;
	b=LvWJAQV5VCtfS3EcCt95TytQ6DieVgRSY29TupxlBIjLETvRQOqZCLczCHLVv+NTEs1u
	 xa3zLHoMj86VmftzqsfEBmWSyAkD0RNzW7+4sq4gMKO+/qQ7LSgmaw9gBORvwoCIWLS1Q
	 cPQMdlOyONNsPU84EYcyOJfPX3HhhCwslZS6PTa9+o+kvGh+36owaM+AGJl+J8S4wc8gv
	 R2EmEAoHRPvHr2dQYOjEwgKzk/+FQ6/FJSs0OGohnrn/oh4oo1XKv4BmPnjsMKsrH+8aF
	 VTLod8hDB9s1xYdx+pbODpx+J4SU3IP4/YEn7p01vuxfpT0xMKmQzd+4JCmeyxx9uSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4lmpKexhmUBUyr3dofm5QkpWTM5ekh/sQyHO0pZidvI=;
	b=gtFKRAsV8ewGqlGxoWSJ8bb1sV598vw5OnnqjLdQ//NYHEzi6ElO5OzYZqPzjjStM80v
	 J9kwAgUkahfxy7wlwD/Jcl7L6WnPuY+wVsW92cFK9Vas3FOlWMrdLFdUrtXrqVF9GXiCc
	 saJRAuJggIBs7GNHIsyMi1gIr+J/7mnb6qmUlj7fwO87QLL5xHmOaNzZKrV3Y2P99qAEl
	 uFpA/P8q2tt0s4QBOojSxgYMMWtjbaOLVnQ+8n8dr9XPmg36ma7jiCaTRK2h94N9nVNwf
	 kNMJT/9eFzCQVRgtUKuIA0bZ8sZqklJIiy7V3+Kt3FddKd4hR2nNderyg+NwHi3X+kA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=aYkFrtjE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2126606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2126606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=aYkFrtjE
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso553712a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:25:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796973955; cv=none;
        d=google.com; s=arc-20260327;
        b=rvgNK4Ft+u0WyEaQVJ76ORg58ce7HeQnU5nT4DPiz/7NOkhkaLlAx1bpMIH6cB0gbL
         kS7741jRvAf82ALJ4KbrU0Iky5Dzl6QCq1mHM+NKUHrN3sAh8qGLxSHom7/vB37d560D
         hqkVPA5tlx/t2gP5n7y2vXgbX2VzQW1lW/zWPFTqrZn1ymDPXP5LO1Gznc8plsMkv65m
         hSZhSOclh0lv1hVvNbjWVF8hzMvTG/AEze+zI6L35YStoV6wLRPPzyNSzlUx/FvZUdX4
         rEuPLW1a/30UV57qdpROp+GaV71ravELOGk/s+1ZNUlBO13N+Tz1pBD9353+pUB9Kjr1
         TkoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4lmpKexhmUBUyr3dofm5QkpWTM5ekh/sQyHO0pZidvI=;
        fh=hgIOSwtIT7tHb8r5rZK7OZ90wivB71re2oPdry0s3AQ=;
        b=LHaKR25mp7FAW07QTiElynWYEphBoZRsYl3iYqIupPESh7dB9+suGCNys2b3Quw5aB
         +7+TY1DwifucaUBv/c42LJQXM3p66aGdofeDKXppcDvvh8IX6+V8weG7ujwEvUMeY4IY
         xw0ORpf9BngL3iYOnINTTIBL+AgrA1MvD3tLkVyJJgIlhQzHzw420FBZCd2PnXbLG+8w
         HRR1xC5FpyIiWpSwc5S3C3vNnOm7PvLs5Pfw4bIIpCAO28t4Dv2CXgzWPH2MTfOC0O3G
         eWc7KTe+pNEfCrd7URXlUvLCZ6jI9YGDESokWPZ1hHHrt4nQ6oR7b7FxmlCYynUNVrEa
         IutA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796973955; x=1797578755; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4lmpKexhmUBUyr3dofm5QkpWTM5ekh/sQyHO0pZidvI=;
        b=aYkFrtjEfijIT+CR7BxyhN8r4tpdopiTKEsFAhWeHMYEbZFU5d44hPq+wks6PFuSll
         aWb3lBYw0ajWdK6X9ziggRwh8+5PRuiVe9ULlIyR9BAc5fNa0A28mQyDlONVQQlO9Ww/
         kef659XU/+n1zaXZcSNhWBFsmBTrQbZycGPocKZC30qawN9XsF7meBJM+LUtBSJQvY+V
         Y9ps+HrSgJD29ZtWy+ZqfAoAgozIwvSw9Il8kWqYSH/wIFSf+SvmbWcx2rQLCCAMjQWR
         ty+onVBnz+I6PqKBz0o1kO3sKrDioJp8BPy71gtOPknfBzQhxE7wUmnGm8fh+XR/cBHk
         OZww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973955; x=1797578755;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lmpKexhmUBUyr3dofm5QkpWTM5ekh/sQyHO0pZidvI=;
        b=pJ9qCxeOKZk0B5zaAeuosOwnMyDkW9NGUmivhJ/MDjKNPwndThwtEHlhcB8rTuBcU1
         DFExuV2GO6B3VMZ8L97/m08IVfSs8KEPMp5VmZ5GQ8YZAeBfftuZJC2xYLXvTYYZVG/D
         m6J+FVj22CHsEXEVC2rDd8I5Astx1R7q/a1Cx2MEAV7XOuIV6awnD38u6YSx9Pmax230
         VZjM4UmZZYw4WiLffHc5tP8f2W+9Dpe6eW4R8SkQuuTpKAQueVJfzOeKr6VBivzSK1SH
         ZKFTvH0n1MDbd+4+DL6V/RrKn6Xsox/AoV+rXUxJ3Jd1xT4CP7+rYoirjsbxRB6F7mUu
         ly/w==
X-Forwarded-Encrypted: i=1; AL+hErG2sQ8PXRSMRzmC/YRR4SLyoZ4+JkgtcZqKhPr904gTCzMJyqYHRy/tHFWScYfBXnyEWQLwA4fxhiirZ50=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqT7uKVUl4sV3ZpVJXjXce3Rb2+AtxWEd+jiNCUS6CcTKfEWsF
	6ws7OuuBkUBcQ7+ch/88z24j9USd0iAI/uiLHWIiDLP3S2t9tadY3W6pasW10bQmTIWDkhDzqvw
	TP1VTWNUlTNskW/nssdELclcGg5+KDR9SDp1qDxIztw==
X-Gm-Gg: AZFdTZe01V5tWLazkorSvK3XPDTpUnEB+edrBbnSs4nfc4LWZo5eDSzO5fPyRJhvJV2
	880IY9Ed8O7nrycDbhPUmHLxvqtHKu3NN+gFD/Dxot7CFJKslG0G8tOHDfs6oQKVdvh8NdPyWPP
	XrAoGaqUsTK05skMWeUIEwQcjOc3amOWVy6okQLWhoQv0mK3U+wJTbZ4NfnAyktCc7Jq6OYXtzg
	DhgaIbsLNO2xTMkAmHbDYzbv8EKSHDgbSuIG0SLc3KiLIwy5OzRaI55cy9aYChN0gS7BKJGr9sw
	2DB4j+vgkEjH4OzrVrPKMzyEXxJqFRuT30mCkQvjZ383g9b1UG0P+cku17HfNyum3/tneqzVJ4R
	0r0/bMJg1QLGt/FI1td0U4wlhVSrqvzLXbIBqzVU=
X-Received: by 2002:a05:6402:1941:b0:6b6:fec8:d0a8 with SMTP id
 4fb4d7f45d1cf-6c16d654af5mr1075620a12.43.1796973955053; Thu, 10 Dec 2026
 23:25:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210055041.60488-1-cuiyunhui@bytedance.com>
 <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com> <CAEEQ3w=HcSCqMh478WXYYc5YmmLPkx1QY-DJiYgi_4=1Sr8Avw@mail.gmail.com>
 <0f5989ae-1f0a-4652-bc06-55593f88b6f9@linux.dev>
In-Reply-To: <0f5989ae-1f0a-4652-bc06-55593f88b6f9@linux.dev>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Fri, 11 Dec 2026 15:25:08 +0800
X-Gm-Features: Aa3M54oNcCi3wW9RAKUVKYfwzLuEkjBbDViMI6P9b0kEKlHsyEKavZq8jyxtSnY
Message-ID: <CAEEQ3wm6+BDXFVJFQ2rP7VNHuZrouwPY5_z17_kLNBQ95mFd8Q@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] drivers/perf: riscv: Fix crash after PMU
 driver unbind/rebind
To: Atish Patra <atish.patra@linux.dev>
Cc: Yicong Yang <yang.yicong@picoheart.com>, anup@brainfault.org, will@kernel.org, 
	mark.rutland@arm.com, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, thecharlesjenkins@gmail.com, 
	linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Atish,

On Fri, Dec 11, 2026 at 3:21=E2=80=AFPM Atish Patra <atish.patra@linux.dev>=
 wrote:
>
>
> On 12/10/26 7:46 PM, yunhui cui wrote:
> > Hi Yicong,
> >
> > On Thu, Dec 10, 2026 at 4:44=E2=80=AFPM Yicong Yang <yang.yicong@picohe=
art.com> wrote:
> >> On 2026/12/10 13:50, Yunhui Cui wrote:
> >>> After unbinding the riscv-pmu-sbi driver and attempting to bind it ag=
ain
> >>> through sysfs, a subsequent perf_event_open() dereferences NULL in
> >>> pmu_sbi_ctr_get_width().
> >>>
> >>> The built-in driver initializes a single PMU at boot and has no remov=
e
> >>> callback. Unbinding therefore leaves the original PMU registered.
> >>> Rebinding fails with -EEXIST, and the probe failure path frees and cl=
ears
> >>> the global pmu_ctr_list still used by the original PMU.
> >>>
> >>> CPU PMU drivers generally do not need manual binding or unbinding. Se=
t
> >>> suppress_bind_attrs to disable these sysfs interfaces.
> >>>
> >>> Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI P=
MU extension")
> >>> Cc: stable@vger.kernel.org
> >>> Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> >>> ---
> >>>   drivers/perf/riscv_pmu_sbi.c | 1 +
> >>>   1 file changed, 1 insertion(+)
> >>>
> >>> --- a/drivers/perf/riscv_pmu_sbi.c
> >>> +++ b/drivers/perf/riscv_pmu_sbi.c
> >>> @@ -1587,6 +1587,7 @@
> >>>        .probe          =3D pmu_sbi_device_probe,
> >>>        .driver         =3D {
> >>>                .name   =3D RISCV_PMU_SBI_PDEV_NAME,
> >>> +             .suppress_bind_attrs =3D true,
> >> reason for not fixing the legacy driver as well? the
> >> issue also exists there.
> > In my opinion, the legacy driver may be cleaned up separately later.
>
> I think it's time to remove the legacy driver altogether. It was added
> because there
> were not many platforms supporting hpmcounter at that time.

Agreed, that is what I meant as well.

Thanks=EF=BC=8C
Yunhui

>
> I think there are enough boards available now-a-days in RISC-V that I
> doubt if legacy
> driver gets used at all. I am all for deleting it completely.
>
> I will take a stab at it once the counter delegation series is merged in
> 7.5 unless someone
> objects to it.
>
> > Thanks,
> > Yunhui
> >
> >> thanks.
>
