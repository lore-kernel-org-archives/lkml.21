Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002882;
	b=rA+fzLhSN9wf29U3yHFABM6ynm8WFTa8DBW4CUarPNmeOlO51jtaqBbkyfN2Qg2M9EUf
	 BlCWBnABNTlbYOaJE4E17lUp38gH2Y0z9/oqTEIsw/rfAOqkihB6ioZcSVlbDCnRrJllW
	 5RaSMJe0F/96lfHxu5vePwXVMhCrgfRH9hBZyB7XYT6VOk0q9L3kJAV7Nu/tzxr6p0/W1
	 VA0tHwgy4XlgpsupS1EkxuVd3y+uhjT17E46oNECYcl4epRlFYUBwnUHu6A+McCC1mljW
	 v/3gHDXDEExAc1p48mrnuRuFDqbSiiSwrqZnp3uEZX/wQKJMady29cveYVbSAs338kQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002882;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WbUHUdnlPn0IonrOD51naphoAQNWippNVkpYG8BD0wo=;
	b=HBiQFEF7XcsigYrMwZhMYsFgIHnJJH5s0h1EE2ariLTp9gIQAQtzdaEJBumovkt+ZfLC
	 /pHxdQykfryZlBMW0VeSC6KDX76E/6hHZ7ZhU7J79aCn9klriggUtpu2migt6QbJE2ZZn
	 4cA7QOS0a/ubvQ2namSByGAxAzbjqoSJXxnGtIObJc+VMexonIhF7QlQ/5hlnhyQZjLGS
	 dkt0o1jRUGkOEXfgn7lRdJxCB3JPQ41hVHWq1vm0yZyhyL1syjRRJ2zzdWxSPEUzwhW70
	 GgdNHXXc9/WpuOdKxyom6oJIAKDIz3t/7Kg4+vnN5uLxDL1I0mDV9Jrp3mA8eUDN0Ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aKLO8gb3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fhjX+6y6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A188606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A188606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aKLO8gb3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fhjX+6y6
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvYdl2282344
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:28:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WbUHUdnlPn0IonrOD51naphoAQNWippNVkpYG8BD0wo=; b=aKLO8gb3w7bvZ2VU
	kM+5PI+PieeG5mIFXweTxB8zKbo5UDQWcyaA6XCnf/WZWkL82/GasJ/2Uf4cFmMJ
	D64Q/W8xTAOeakpOHCIZyj32NVIbP+aPdFcs4lYahtmgaLaNWc2aq64i+bb/eQDh
	QDnygunavWQSn0VYL2c9oLyKtG5jFg5MCtouP0QxAUAsGglBAEsbMwoWr3PlwrdM
	xGooqIlcJUxBYhr0lFmyeNQ5a5GdpaC52YBSzyjjr7PhOOc2eBHUOgj5+P3TRNrW
	BhSy3nCWpSoycdYAWVU267XdhIiVpyXPrluQa+4VE5D9sbEIz/YYtb12bsC39MDh
	oLY26Q==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf1tw2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:28:01 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99c47fe8cacso768597241.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:28:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002880; cv=none;
        d=google.com; s=arc-20260327;
        b=CStj6KhextzBXQ4epBv7S0PqLBXACKB0Qvp/WbFViDn3S8ZYOBhR0T4GwWhcZlQ4hP
         z58doFx5h7aK3/4+iarDhvYgTpW6VExgIB+HQISNOfYOQxG7TNcT65EEZMtKNSe8OEgL
         wQW8IlhouuNVVHjfJbjbyHRowVf164G2QCxnOfdoG6gQXBCNLqdjc6tfqg3ruTi+Pk41
         yYy59LIxXJ9Q8c/nxkCMBLZPl7sBMcaRMk47PBb7w1XtLbZ4vFJtN4vN743LGtLVhw7/
         ulPfxUPpBFtgVXtkOLmXCFT+x1kGGg2ht5tJCLjPk2G+6eIztQhND8f1jkdvIzUsxMNA
         fBIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WbUHUdnlPn0IonrOD51naphoAQNWippNVkpYG8BD0wo=;
        fh=/h5iT7aDQoBqrZl+Kfq41i7VU45UzJ69d1WQTrR/ox4=;
        b=KCsmMyRT4kY5fAUraAkVeRnNuESt9YDyVFSO//R/e0WGr5vY1eoAvlYsv0AmoTLGHa
         wzQ2rlCtdXp3SY136CiTrN9P0qbmlDDM3xt4UAT0ufv/aZLzyrUT6cGNN0shVXPNH0L1
         7DrQS4yIRugpkvjLqGgIqi88MYTsdzXaS5em69HNkrZd3dKpcI1GGfk3GQc+ubYsb3Qk
         z27uP5VwgBHj0/He86UgFMhddNHO4m5t0i6rxHHeSvazvKygg6MfVe/VXzF0OglTYlzZ
         R/x5Y2EoB1LwXPJRqtVK5eOyRUfDNJoTsekeJ2lm+h8Cvc5Pu43CcteiqToKGCZdfEvq
         xqzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002880; x=1797607680; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WbUHUdnlPn0IonrOD51naphoAQNWippNVkpYG8BD0wo=;
        b=fhjX+6y65SBFhR2UuCzPOFoZBtyTTdwyACB758fs7sdjzNFhYQGVxaCeQhhBxgJ0f8
         19yJ8OP46g4hkMGu7DZdpPDqZ9YFHe0iKQ0uRw1ZB9pR0H+dqStM/axSKd6vf27KHRdy
         Zzlkv6DkjqCkDuFWCMFeR83TKMTxTfgWn+fiER78JGdmxMr5P/888wFhAF3d3+kM2N4v
         A7G583PEzf/Bjl0gviemU+uufEDHcux9DOZHYH9dugepKSh3UbJUWQyf2sx5IblMytUP
         WcZCQcFhVSdLQ/mFUk6ABm3zlYqxooZmf1lvvQhNcSYnwTd9BtnfTcGdZpQ3slI5P6kQ
         nXzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002880; x=1797607680;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WbUHUdnlPn0IonrOD51naphoAQNWippNVkpYG8BD0wo=;
        b=Q4xEf/sqbnEbHU77Vk5VvI39DTe676C5Q4/7NGxcTfqmjp1LyOai2XGR+n77E4cwZI
         3HPtLwKK/atUG/hArTelPo31fkLWf6youFZOThAPxsbP2B+39BppxlS/3mXYHMupVWGy
         WDEOMTiinx9MRIaD1k5+0M2epB1sMAhL/k3JU/Hosg3mFJnaCCf9cPQcBatFmpTkNurB
         mIdumu0w4ovf0QhqJBPNH377hUNBfS/CGLAEfhdEFdRS03rImDP65AQ5mGQCeLXOWgHE
         G60UJizP26DqF+aoG0CDbeVQdP9jYwF6gNKP/LFnZL6QqaprqMa3kB2I0EgvRHllCpml
         tdOA==
X-Forwarded-Encrypted: i=1; AL+hErG/mGVbGiIVc0MNT0GhJWt7nyjzamYRsWIixWB/i2vQh5Q/ay94HbI2fzZqGiVVXtPNCkMHiojAgwe15DA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOWyPaOuBHRURyVQTh8R7t+4KgP0pqrtNcXa7t27kncrI7K1pz
	JKZIeXyqItDXDBIujxQfVAhc/cb0P9xUVydHhZwRGpagW2OkswLGFLls3kUf3uGa1rHhRLZpy1w
	jL4m0jGoDzARSDzaZGf4UNYUWD+Q35lbEv4/WcB/orMD6y/T9qmG1CxVYFGMown+WC31Qim1Icj
	LFvv7hvf+sQ6XCMRWqW2lKOV4YY58TSSXkryrgs5pVdg==
X-Gm-Gg: AZFdTZcykGhJ5nZ/HYip5fpIxZ4UidhKVIUfPlR1aAXpZni40yh6iigjW8t9dij6O+Z
	rzJHJIt06DDVGTq0uf+7T6Zz0Nl149LczEezeeDpECt7WrfWPpp9Hmfl5Q4OIk8pLXCelbzC8yI
	Dv5aQujNKR0IOJNqJ6F/ZUjAiFMyfYFTnqbWIpQYuxEjc7b/lLN19UDuFdXeiauuQ3+wFy
X-Received: by 2002:a05:6102:91d:b0:7db:f6c:c550 with SMTP id ada2fe7eead31-7db732f4650mr2369808137.30.1797002880350;
        Fri, 11 Dec 2026 07:28:00 -0800 (PST)
X-Received: by 2002:a05:6102:91d:b0:7db:f6c:c550 with SMTP id
 ada2fe7eead31-7db732f4650mr2369776137.30.1797002879850; Fri, 11 Dec 2026
 07:27:59 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-04-k3-pm-unlink-v1-1-44e1be19fff9@kernel.org>
In-Reply-To: <20261202-04-k3-pm-unlink-v1-1-44e1be19fff9@kernel.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:27:45 +0100
X-Gm-Features: Aa3M54po9aABrh4-OFEOcf2jgB1SAqqrrORnqnfJMz_dlb--KWMkYPCuyvwNfEo
Message-ID: <CAPx+jO8rW_9nTO=Xf6+UdUhsyQic3TtQesPiMw6N9QbjuQmE1A@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: spacemit: Suppress driver bind interface
To: Yixun Lan <dlan@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        linux-pm@vger.kernel.org, linux-riscv@lists.infradead.org,
        spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX8JP7LuHSoQMs
 fbLGkOMihSR0gIB+OqRrHoBAe/vmtHydzHwlBGSopTLJOjVqaKCJGbhlIjFLzlgAyPT94CC2/KM
 i7D0c+xhvgSqMZRQGFpZt4WSnSDWEa4=
X-Proofpoint-ORIG-GUID: NetNZ1nKbh8wptAd1ZZE6p7Nm5Yj_JtK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfXzOyDU78LGcAa
 9H2J+N43KIobTQgfxEmymGBdxhF2CU5pxcP7Di3HjxS2WsbLbsCBpDyKTbMfI9Wkug9ZsWe43e4
 tkdL/s6mn2BC5zMBwreNCfge6OmRBnytYImnqwAJBPliIEsUEobgzNGBe+ebGFaJeFL1skqZ7vJ
 QHTmpT0qrN6fVlWGwZbgHdjM1ZDvnb8ZPjeWO38ax372PNoEOWggNtXckLfaUwBkIO8DgNbCp/m
 2TA9sObuQZCCqLK4PrExtNy3NEkQErETNIS0B6IjV3O87uWfkM3NDz2KY7xch5HAxavpp2w+Xuf
 guEc6rHPslzCU/tEr/6oW7lxPqRFMtecbS66tkbkRXP7q0Pc3HFI2GeaNi72i9ltrE8AbJSq+Z6
 /GTcAyA6RYvwlXlaopsw+gWn8OhTyVxl8GquOVuLCvIaeS9wyD7AsuotMTmTfubd3pKtFPxHHh3
 YXoLlAN3BQUor6n/l2A==
X-Proofpoint-GUID: NetNZ1nKbh8wptAd1ZZE6p7Nm5Yj_JtK
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c1681 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=bC-a23v3AAAA:8 a=VwQbUJbxAAAA:8
 a=6GS0Gx379cQHF4yyJ1wA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

On Wed, Dec 2, 2026 at 10:25=E2=80=AFAM Yixun Lan <dlan@kernel.org> wrote:
>
> Disable the unbind/bind interface for SpacemiT pmdomain driver, so
> the sysfs interface of
>  /sys/bus/auxiliary/drivers/spacemit_pm_domains/{bind,unbind}
> will not be exposed to user space. It will avoid a kernel oops when
> access pm_genpd_summary later if device detached.
>
> Signed-off-by: Yixun Lan <dlan@kernel.org>

Applied for next, thanks!

Kind regards
Uffe


> ---
> Per discussion in this thread[1], Suggested by maintainer to
> disable the bind interface.
>
> Link: https://patch.msgid.link/20261112-01-pm-device-link-v1-1-8932e08623=
78@kernel.org [1]
> ---
>  drivers/pmdomain/spacemit/spacemit-pm-domains.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/drivers/pmdomain/spacemit/spacemit-pm-domains.c b/drivers/pm=
domain/spacemit/spacemit-pm-domains.c
> index 9d77d3f4c182..8f3f9027b0df 100644
> --- a/drivers/pmdomain/spacemit/spacemit-pm-domains.c
> +++ b/drivers/pmdomain/spacemit/spacemit-pm-domains.c
> @@ -415,6 +415,9 @@ static struct auxiliary_driver spacemit_pm_domain_dri=
ver =3D {
>         .probe          =3D spacemit_pm_domain_probe,
>         .remove         =3D spacemit_pm_domain_remove,
>         .id_table       =3D spacemit_pm_domain_ids,
> +       .driver         =3D {
> +               .suppress_bind_attrs =3D true,
> +       }
>  };
>  module_auxiliary_driver(spacemit_pm_domain_driver);
>
>
> ---
> base-commit: 6d18e4c50cb03b45cd36e7dd837a503088a102d4
> change-id: 20261130-04-k3-pm-unlink-44399ed21004
>
> Best regards,
> --
> Yixun Lan <dlan@kernel.org>
>
