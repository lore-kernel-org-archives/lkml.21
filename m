Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796206804;
	b=pqKwaXuxQlabfGs6l28I/43uymtVg/CXnfol46a+6HCRbUnyszl6rvDkDbu5wBrlUBfm
	 GOwikGioueMCptYWZvyrdTxx5VFomz4lD6t2CW6GR1bk7EG5XkeLhSXPgIqd/urNIReYa
	 TZ3ZXC8KSgyuPDdHzOsSwTcBjBIiAvcmfaSqS6eY4N8WLBhMUACU89MMNcvKVNzI9yuQr
	 DAOnBlXweis4dDvXzoVHVORA9VmjrGn8sGDxtw5o9pV4IBd4umbYsjh2o5zpEOrQMtQDM
	 O4RDXaZKFzUsB8hsIYOav6ZhSrzt22KBfIHDpP02duukWp8KIrnGEshuKVyhItdzQ6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1XrYvQYnwq21KOunQlsJcwHLhFk+pNF7perVSREAFf8=;
	b=oe7GuO80t+r95X8s5SueKj/fILmGFCYWXGBmSFM433fpzTfwE0nsB7wWo9fBD+U+a2zp
	 FVR62bFsCepwEKym1X/fWFXG1vjrKAs58QpykdG30mogWr95KaBSYw/ylVPNZP7Ad0wZo
	 VzxofgUvNwqOqLiXshvboCw9k9qBqBc1JGKF2tV+7KxuBL7Jqtj3gaMLpkJBYSSs1sOZz
	 GQs9l+8aXLxBxKZp90zTsSYWx7tbZiWxO6iUGb72Fa5/3HfW6T4yszZMv+82WW7yu58eL
	 xEyvcyV7naMV5vU47k/o5OG1iaxVZvrsSdTcuP3K9v0hHvUwOnnjvt97hxZsSriBrnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jYfW0aDT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Xig/vnX1";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766B4606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 766B4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jYfW0aDT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xig/vnX1
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pGg23829925
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:20:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1XrYvQYnwq21KOunQlsJcwHLhFk+pNF7perVSREAFf8=; b=jYfW0aDTnxTmO7/9
	dnMcrFN1tHL+6lkqqzWsSz6WbhSd/5X/cyGHVSHalmr6ivEUW3c2Ehgf3pmEN9nD
	k2avWenwvZSWNWO/aC5O7PuI982Vo0Mf2UAAFXpZqj7+w2reKfSeDVI35smqeYH8
	0xXkdD1A53gqQv2Iqdxp33aNhHdhyCMwEYkPXWglB0DacfWLz5/24rm83v5GaEZd
	80npmVEz4+/7X/Ysm5tv9GOn1M+8cx0SCR/QNXTxHNaI7ioiSy8yJlpF3pbZoAnA
	yJcSvxZDwqR6ZuplR9skWUJvbX2iiJQz7nezIiLocXT47ZbJef1NYBt+4l+DqDhn
	iV8WOA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9k19q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:20:02 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d2c49c3d9so168090341cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:20:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796206801; cv=none;
        d=google.com; s=arc-20260327;
        b=sckmgY5iC5XvMLOQbj4OEuCz7tEzIiRyRisSfMacmlv6nyDv4tZyhN+Uq29mPDoTah
         5Tx/nEcJHevEeFXtZ1s+E7rrru0h5c2xXMVb/y62iEBdw3VB/wYLXXKSGKmeIvSkcNVG
         U7PFS9QK8cwS+PiFE066BJEAy7FI4lrbPyZG610E7Htsna1DPVsesk0bzvSag/Ac5VkY
         4d0GLaPRQoy+WLoTniN+PeWRnwcW1eKXx/C2RtOA8Njk67rGorAfa9/WeSj+gwGZqaip
         hhw22O9iY5j9EYl/CNtkpAayxFQfD0Hvyy9lDNVIprIWawfXIkVdUDEky3jTIOf4y0Fy
         I3FQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1XrYvQYnwq21KOunQlsJcwHLhFk+pNF7perVSREAFf8=;
        fh=MGWtHYM1OvjaByXY979PSjt4TAkR9mcKXQUQ9EWKdrw=;
        b=V1EgVR6WZ+X9lNIlAYxI6x7FnKq8tDGHJ6sfgdNxy7QeE5DXIjccL7GG7+3I3AvR3H
         a9MMx5g8/NXycGY8TD4nltUyiRM7b4MFkRhzFIoLnF+q5h98d+8BdA5oXnut4z8qg4Qf
         0zdJ/053s9Dj/jpzgc+0U4wRaVz/IJPD7DT93mFdFHocAvuSwQrAOODtPjr3im+Jyhup
         hKed5Quz9sh+tuiqnQL2qmxzw/BeBbzeBzwmjQMPm5ojhBEMKd+oph/DvDR6PwZFpm6S
         rcgvLp4Mz8yhB6naxpgXvZ6v96KYH7ZLbJHYKdRLUjdiON+IHUoL2pYnK9dDvqQ3PwNY
         xtNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206801; x=1796811601; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1XrYvQYnwq21KOunQlsJcwHLhFk+pNF7perVSREAFf8=;
        b=Xig/vnX1tRfYci2VCzjhTE4LhWXU2J90xu3KXkXBVD2zdn7aTD/XAUUG6Bc6NoZ2FG
         4G3ORx6CKR6bdeFMxPwHKoaZOeYEO/IYFXCpcLdxl5L/941leARJwcOI6BxH4SDcOnbB
         X2ZIGTNozWSh4PYX5ZtNJT7gxQLnEyTkNBfAD+zFhVTEa/uiLRKDmJB3eAA9MxEwgw9X
         DYmO3S4JJIZYCHJ4bdQn4l0Ig4ZdqTYCll8GxJ/sKAULJmXfbYh4kSAEZpfuc7j93d58
         tywJ9xAr3aPHCcDHYmC9XUZCpGNZWLv96BTrFwsbUs1lUaFBxAxAMhf1xipoVa3WWMxc
         mhqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206801; x=1796811601;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1XrYvQYnwq21KOunQlsJcwHLhFk+pNF7perVSREAFf8=;
        b=iXhUbWRYRV6PFgtNsPuEuDpFqQyXFOgE7+dZe0u52VyCZFb0BWnmg/ElHA0eCCSVMu
         KxejYF+GNjNjmP/n9HFNe3m3YTJo4o6iEtF3pSAMulq54JFx19yw0pI7gpZx/Fm60SdI
         JFQxmuVZK2GigwL5jFmdVv0fyovbdA0xeqWvdS9f9OnlDzhwrsYZa50MBGR5RK7QmC7D
         g09FvJTk1LDxRUyCOrAic2zwhd4p6BuJ6leMVnM+n+Blw6mCa9ILILtaxkiQNhhtOLp/
         YVuFRr1tlyvgjj7b9AeK+pm1sSr8DFK4mH46xVVtek+cz894c8z6EUWqlc/sr2ZRQd4h
         I4tQ==
X-Forwarded-Encrypted: i=1; AL+hErErWjFaUfawDABSem0C98H2PsSSHoHNo5nhrHnp6WF+mQz3LWW7pJVMVVWkG3imNUXqxJa6Va9JTjEpJ/Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SMZq0LD6uqkiVvCzprVpCZBiU/YtOl9HwgC/1CVWyuiDxxp+Q
	eNzZFmyAlWPcw9Pxx6LAzDOWSDZ8I8QhAqrgiiTZkAsBS7yqdvJy+EFf4dC4a4S01pH9xIYZ0YB
	aYdjpkT6LBe7A8VURQ+xht7NiS8BxpR8jhgh94rZVfft41YnNHu789WOopx/ELpPyqxTZcbtdb/
	wzKgKcXvkder2F5sXO9FDg2g/+Ogif2XrDpZYKYgCR1A==
X-Gm-Gg: AZFdTZfvPiPtt+huFUhaPGGeCe+P3LhuBzkakp2k+7rikXFYQzaS3/q+LYhvzvIpE8s
	YwPJBebqEyYDn1xSrMPrNMjW0VBQLdE/UyyjLangdMtmq0y+SODRHzDE3w6cwAooz/FHog2xjT7
	wP4kh82zNkhcdzwvQ9cu96LZY/YXYrXgCMUIHaSzCbPKdRZ6iUJg6KKPxmAx0OpT8kZtmoqdaVD
	TBWApl7bBccrxeYgQ54m6viFBJaGRuHuZxfCJum5TPS85aw/MUXbQQ25sYIWYsazJyCDuaQwtg=
X-Received: by 2002:ac8:5a53:0:b0:55d:36ca:3d59 with SMTP id d75a77b69052e-55d769b8650mr794851071cf.12.1796206800564;
        Wed, 02 Dec 2026 02:20:00 -0800 (PST)
X-Received: by 2002:ac8:5a53:0:b0:55d:36ca:3d59 with SMTP id
 d75a77b69052e-55d769b8650mr794850681cf.12.1796206800010; Wed, 02 Dec 2026
 02:20:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-mhi-suspend-fix-v1-0-451bdce5733c@oss.qualcomm.com> <20261202-mhi-suspend-fix-v1-2-451bdce5733c@oss.qualcomm.com>
In-Reply-To: <20261202-mhi-suspend-fix-v1-2-451bdce5733c@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:19:47 +0100
X-Gm-Features: Aa3M54rrge6sHXbXAtYDSyDLxefi51TWj44aFNdphdi1HuPR57lIh19sdp5QBLk
Message-ID: <CAFEp6-2_Zgnj72HgV4Wppe-at1_wK=SiJqeL24LE50AUhoFpBA@mail.gmail.com>
Subject: Re: [PATCH 2/2] bus: mhi: host: pci_generic: Use mhi_pm_suspend_force()
 for system suspend
To: manivannan.sadhasivam@oss.qualcomm.com
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Len Brown <len.brown@intel.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: wkRzNoIrNl_3AC0C9JSeg28nIZhG9XxV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX2NKTu4ktWLm1
 66psn2ucEazlFb9CFq73kMzW/DySOFoosr76kMMjCNWkhByp90Z2Kx9TcmmZMVWpEBkxtEowKf1
 oqBYYq3lan89V4adKgEDqLlT+TWRmsk=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0ff0d2 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QyXUC8HyAAAA:8
 a=12edDtJj_M_IHYtpn3cA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: wkRzNoIrNl_3AC0C9JSeg28nIZhG9XxV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfXwmFh8il+er3r
 RPU6p+S3352SW4tVufFeqwS2y9LXFCBgGnjPQdycKplT2L3tS3NTzdnNVZcr5xo1Flew4Uro632
 qLilIZd+WO+Gtr3af9JjMawKD/JLGeiBvQ7LqmmdRd1CZVAihXq+toH+Q0SloPErQliWoS7ZW7J
 vxIa9cCjTNepm11MhcoxVlIXceYItd/Wq+c4hsF4WjPXUXsvQl/1TMbCt92U2ynu89fV9BMIDP9
 zfDoL5uN9QVuxEXPjybYFnnGAWRdENCGPZ2bjIb9/oG9I/XfnhTbEaz4PUADBHurLy4GLk5euOL
 4iKXMzGnUnWI3rt2vH/haPH7yMciqS8hsYnnAKOpg4OblrBOBBd9pIhTTQ/ULDe9AzMd+O5y2fc
 GBqF26g9D5JWYM64L0aAaawyIK0HjzmNFj3rTn5Z1R2J6Kqcx5NcrlQlZXVkPOe6Vs/uRpZj5kD
 M2tzC8QbctjFRr5GtyA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020040

On Wed, Dec 2, 2026 at 9:44=E2=80=AFAM Manivannan Sadhasivam via B4 Relay
<devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org> wrote:
>
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>
> System suspend reuses the runtime suspend callback, so it inherits the
> -EBUSY abort of mhi_pm_suspend() when the device has asserted WAKE or has
> packets pending to be transferred. While aborting works fine for runtime
> suspend, it is a disaster for system suspend, because a single driver
> aborting suspend aborts the entire suspend process. This is what happens =
on
> Qcom Glymur based laptops and Lenovo Thinkpad T16 laptops, where a failed
> MHI modem suspend aborts the whole system suspend:
>
>   mhi-pci-generic 0006:01:00.0: failed to suspend device: -16
>   mhi-pci-generic 0006:01:00.0: PM: failed to suspend async: error -16
>
> To fix this issue, make use of the new API mhi_pm_suspend_force() during
> system suspend and continue using mhi_pm_suspend() during runtime suspend=
.
> To achieve this, split the common part of the suspend code into
> __mhi_pci_suspend() helper with the 'force' argument. And set this argume=
nt
> to true during system suspend and false during runtime suspend.
>
> If the mhi_pm_suspend_force() API returns an error for any reason, contin=
ue
> the system suspend as there is nothing more the driver can do. Later duri=
ng
> resume, the device will be recovered if needed.
>
> Reported-by: Len Brown <len.brown@intel.com>
> Closes: https://bugzilla.kernel.org/show_bug.cgi?id=3D220020
> Reported-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Fixes: d3800c1dce24 ("bus: mhi: pci_generic: Add support for runtime PM")
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.=
com>
> Cc: stable@vger.kernel.org

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/bus/mhi/host/pci_generic.c | 18 +++++++++++++-----
>  1 file changed, 13 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pc=
i_generic.c
> index b1938c55ffda..9eb7dbb68d2e 100644
> --- a/drivers/bus/mhi/host/pci_generic.c
> +++ b/drivers/bus/mhi/host/pci_generic.c
> @@ -1694,7 +1694,7 @@ static const struct pci_error_handlers mhi_pci_err_=
handler =3D {
>         .reset_done =3D mhi_pci_reset_done,
>  };
>
> -static int  __maybe_unused mhi_pci_runtime_suspend(struct device *dev)
> +static int __mhi_pci_suspend(struct device *dev, bool force)
>  {
>         struct pci_dev *pdev =3D to_pci_dev(dev);
>         struct mhi_pci_device *mhi_pdev =3D dev_get_drvdata(dev);
> @@ -1714,11 +1714,14 @@ static int  __maybe_unused mhi_pci_runtime_suspen=
d(struct device *dev)
>                 goto pci_suspend; /* Nothing to do at MHI level */
>
>         /* Transition to M3 state */
> -       err =3D mhi_pm_suspend(mhi_cntrl);
> +       err =3D force ? mhi_pm_suspend_force(mhi_cntrl) : mhi_pm_suspend(=
mhi_cntrl);
>         if (err) {
>                 dev_err(&pdev->dev, "failed to suspend device: %d\n", err=
);
> -               clear_bit(MHI_PCI_DEV_SUSPENDED, &mhi_pdev->status);
> -               return -EBUSY;
> +               /* For system suspend, sleep anyway and recover on resume=
 */
> +               if (!force) {
> +                       clear_bit(MHI_PCI_DEV_SUSPENDED, &mhi_pdev->statu=
s);
> +                       return -EBUSY;
> +               }
>         }
>
>  pci_suspend:
> @@ -1728,6 +1731,11 @@ static int  __maybe_unused mhi_pci_runtime_suspend=
(struct device *dev)
>         return 0;
>  }
>
> +static int __maybe_unused mhi_pci_runtime_suspend(struct device *dev)
> +{
> +       return __mhi_pci_suspend(dev, false);
> +}
> +
>  static int __maybe_unused mhi_pci_runtime_resume(struct device *dev)
>  {
>         struct pci_dev *pdev =3D to_pci_dev(dev);
> @@ -1780,7 +1788,7 @@ static int __maybe_unused mhi_pci_runtime_resume(st=
ruct device *dev)
>  static int  __maybe_unused mhi_pci_suspend(struct device *dev)
>  {
>         pm_runtime_disable(dev);
> -       return mhi_pci_runtime_suspend(dev);
> +       return __mhi_pci_suspend(dev, true);
>  }
>
>  static int __maybe_unused mhi_pci_resume(struct device *dev)
>
> --
> 2.43.0
>
>
