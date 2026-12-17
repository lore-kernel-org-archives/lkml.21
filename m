Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507441;
	b=rqrBrwBDR7Tz+Ryh/W/9gnY5A0kwOYGVrYgRZNuOTq8xe6oQFsLMoeua/5b5IOnITMCx
	 ZAGGeCuYW+R3aHG/dOH98AjBOsTPfIr62GaPY/hxdNOjMl/ztVB+yZMXDmw8EZkEOVJv/
	 bnRxNMJUjwgLPnR1f2hDkYVeVEQNOSoag7ayIFjP4PUzTcKDzFH69qOYf6Gcd4Rj6TMqY
	 nFhJR4oOf82OJlVaJ/rc/q9oE1eTympF5D4ufW8jYKRdTkGs0UZB2ki5Uj04VEU7BjSyc
	 qFpxqatT2eJ2neP9XYl6VA+dJsHWIzZ4851kox528/A0IaBC7m4cWRhLshtOBzSyrOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507441;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YwATPNuT+2+Xo6y/mkraIy6Hj44dukuFD8MIcxJSD4I=;
	b=d5nzpqoeptYeaEox166lFtJRxM1Js6XTkGsdnV1mZ92AjgnhL7ZdqhyyrDBOV30xeWFk
	 g7pbGBwg9SsH0gvk1V/XiUmPp3AsTWIMLQpEAK3sjginP1YPfejAWh5QDPahgxZ1FCZ0e
	 U22dh7jsWtSJXgrKDHW3NS8rOg8eilTct1LV+BtdycKepmS+KqW7z9wuJQLPMbbTY4hv/
	 ei9paXfFjx1jCwfcEMOpUVXt0siG8zyrjiI+25/OmXt0vndWjYenssz6+T4Tuw+tdk7um
	 YyGlmcHl6rzT+URSA9U58TbhH7cB3orm8lIzqOBibxhG3hTwtbx2rbH5etpZH1KsjTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y3jqNitd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCNI3Z1p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC00606A339
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AC00606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y3jqNitd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCNI3Z1p
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQdcu392465
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:37:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YwATPNuT+2+Xo6y/mkraIy6Hj44dukuFD8MIcxJSD4I=; b=Y3jqNitdh3hk+VTr
	VjTJOZEydzPtY8l6fv75pJxL3G7+NHY6fg/NDK2ajnsWoOFwxPuNyRR6kDr7/L22
	6ZZ8fbvf49WMzNOh6JfAoL+swGZtPblPlDxKbbQ6z4xJsjeaf+lEVhcbeajfPgAX
	mqnvW9i0/srcOThWlRpueR23hRoVPjlLTeyVJ9q/qYzKPcvyuu7Z7J8PEEOpb3dJ
	gYnmdhiYz3gQRgIjgXnzZ6ho6B5kFg3Z3cGKfCzktPYGVmSMxpK8gJURX+uYBIYb
	Rcs9incW1wVp7TVgND5MPteGjHsE0jH4bChR8mhIffrj+dOewtSI7K3NK+kyqo3m
	+5VkrQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunr8kg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:37:20 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f53522770cso6035695ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:37:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797507440; cv=none;
        d=google.com; s=arc-20260327;
        b=AMrlVxfOkzQhSxvIdJLwHOZFo82Y5njJSnnqT/Fp7MXtJWY8kop5bIzC3UJophRyHp
         39WsJ5r6vYLVXk3zF1h2D2wkvUfQW3/JOHw9mW/57xvU8TU+IDLjWCReiIBGYnUOBC/h
         JWVMS5fGsmlZp9eG7RF2HkKAY7dvleS5DMQC9RroOB+vJwjpXbWHQyJmxZw0pxLDNNL9
         Bk+wPrqVLtMTOIX/gAMfXDZygJnd6BooUhpjmtTh05V7g9bSIfQYgQWhXpOJK18fGCxl
         8Xi46sePJUeZMhu9RJ5DJfYkD+BpWAKwx/ZskfMUVbQJjnwIWMGRW2v1GFrXvPYYMyV3
         PgHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YwATPNuT+2+Xo6y/mkraIy6Hj44dukuFD8MIcxJSD4I=;
        fh=dcSvLQ1FU4mVpHH6RawtUI8MT6PrZuAGZTpjLgC7MnI=;
        b=eA+kAKUtu9AKSF6cTzfoV2HTLe3Z3X1fAs4gduSk4Mrt+l04dLKOqnjp+29i5Rryrd
         9mFAL3I5P6mVxGmJK2Xx/TiCKTrvYhioMzqEP9cFjAqOw6XoKs9exqs9haxvJIFWcdN4
         qAH1Tj1a6mk8uqkj/32/9IWHZlPCUo2169i+UPWZZpKiFUGMUWWCpQQoD+zbqNHp8TSH
         syiRi/fFCpYKr2dzcPAura7qnQZ4xOdmBxmgQkmqEobJ0UH7kCuCRN98KA2MhJF+YaNV
         Diu8R3Fin1ibM2Ev3ifiRnBooLjyO1CgGQmg1P8LRVPaFK9YjROtQiVGzEz/3QX8kpaH
         UuDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797507440; x=1798112240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YwATPNuT+2+Xo6y/mkraIy6Hj44dukuFD8MIcxJSD4I=;
        b=FCNI3Z1pBRsSldfZs/XG7EO09Z/CU5sScHImTWUz2EWZpuEOxMcCBRqLjXEhOYmUux
         5ZBaD+UrjM8kiuQV0O2H9bAOAlXFaWDe5fWYd+mok7dUD91mqr5CffJbkmw/V76ykfxi
         4iozDP7cGoHxghqJCZyPmq1Pykh0Tzkf9iiPY7CzpuINmc+80/Ma3NWYLQAC6F97r7FA
         O2Do0NuAN6uDdF9KwMg+v2DG7L45JUvfs8XGfoT6LuDheM46Cn09JRJi3UGblBpvo3yw
         fK+lamJOarKh8t/eT99VtR1EN7UlZ1hFYXF1IwCuBJUCFdXX9XwgRXWFGsxmwfHB+RzV
         VxHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507440; x=1798112240;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YwATPNuT+2+Xo6y/mkraIy6Hj44dukuFD8MIcxJSD4I=;
        b=vETuZGrMVQvJtoUwLxxmGsRHdvsb3XZNodw5yjrv288O9kyiN2n9GNA3nwOn3dzwB6
         92MhG3eICFQ8FxNOODRFy9NEjjO3S/VUFYPXJq+z25Zyl+CFm2JySf5ukmViFabn6v8u
         kmkSbsK0rt9zDwpwhqVhDsWpaUqRIc2Ykq1ew/3Jp8Kk+YNQA22FiNnc0hdgvyUV85KE
         3DzgWGA6AIBl/EOTzNJHBZEC78b4ZMCjZSL7/hDeNzGrEXehY/1Hg/ohMrxPK7CYl6mI
         WdXB15g1xYwkdlGrEvTG7Soy7V+cE3SPisPdWW/CAmschPkIjjEPCm43Lb4xf7DgsYYU
         234Q==
X-Forwarded-Encrypted: i=1; AL+hErEYIb/pk17dnD90kaaLBJo2JvRtdLVIDIw1bwl2y/wCYfbdvSn8MNJFN/WsBnBK9UDh2KixBO6H8TGr0nI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHd/UFeJeQSFvbDvOTvEOH7mywWnx/BMis1OID0opahfkZtnsQO
	2qvOQ1X+GPo5RPh+ZDMDwfoZGsiU6/eSE8RreDdzf+pzZP7WK362PzAlJ/ZzOlpEPpoqul+udPI
	1dGA8jscGvndRQ5AamVuH2U7SjxQgJVZyHcO1MGCh4kvyUDpeWqMPpEdPDN4XBz6xElpuWuzlAk
	ohbVgjeNH3rT8+g9Fc6ULAby4S7qa2JVtE+m2GRPxZ8w==
X-Gm-Gg: AZFdTZc8Q/8Y4xEDM3pi4Umpw5J2Y+iEz7DlhcjENbrjQroW01G4Der4yFQeYl8R5Hx
	zi1PTjPLWn70sx+Fsk1r43E/eg0mazVCTCAhe8QX87fS7efpUQXoVprlJhsHBL7difXXTbVvwIY
	Lo+czTmHAhTml4DK6QjhlGiRqr0a+H0rZTaQc7xM4KYtRR65Zy5NxzzDGu9rExWnRxFpou
X-Received: by 2002:a17:903:41c5:b0:2f0:3a37:c12b with SMTP id d9443c01a7336-2f548feb48fmr15333925ad.25.1797507439617;
        Thu, 17 Dec 2026 03:37:19 -0800 (PST)
X-Received: by 2002:a17:903:41c5:b0:2f0:3a37:c12b with SMTP id
 d9443c01a7336-2f548feb48fmr15333655ad.25.1797507439093; Thu, 17 Dec 2026
 03:37:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213143151.99447-1-shengchao.guo@oss.qualcomm.com>
In-Reply-To: <20261213143151.99447-1-shengchao.guo@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:37:07 +0100
X-Gm-Features: Aa3M54rdo39x-EK-D0evNpdOkMTEZsk6Raw93ztI1OWqQ_PTANJ4DsfMMXqEMbk
Message-ID: <CAPx+jO-ru5t+zS4f5cWkXXNXznC9m2BEUfCVGLg_zAqht=4ASQ@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: qcom: rpmhpd: Don't clamp nsp before sync_state
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, Oleg Keri <okerixx@gmail.com>,
        =?UTF-8?B?TG/Dr2MgTWluaWVy?= <loic.minier@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX8OlppLzhUgTr
 4JPvpSjf1DmLNyFGGLCJ4WSUQWwbVMmLSRV14qd6hOMD1b+/x7at4zfKIJRnxy7jCIe906gDSby
 wEDy/p3qGaYIZe8WrlufLupbv+ZBnDY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX3RbLRFslaxAc
 zeOLSsxqPiVtrYrx57sG5io8ryJXVzcIu25+33nJUZGHDiuGO9Bn7O5qLYt/L9XWxBtIGRqWqcY
 MbYGMqr/qUSJuJzIsW2OqRG0hWyHQ4ztuhNsUwf4LOqCfT1/i/ZpGuntSA7QX3m3/Y9w7rCGSmr
 6SbdthNjeTyOecOaihr+MdzVEnUdChN2tAkruUfLcDuO+kFvobo7bXpFBgSbvbyPtbje6OaRurG
 vC+jJjFMOrXnz1gkr4gDG3zRkc4sPPK0iQ3wvXWjJAIxIzvVNeXBxL9SIhyGU9vqpu0JjQDyjDK
 2hiM814bQAjv1stMI5X38d34lwJTrdjP48a39gnglSFZZfycBM39SXG9T2K6fAspsJGiz7/vC5y
 0JGbYUG0wb3RphOTY3Epmsv+FFd5QLI7YcHHSQLMD87kFtsKb3etG+Dd7LzrTndVotNLjGyBvGz
 5Zkg7vIV/UzL9PK+c7g==
X-Proofpoint-GUID: fJuuksgHC8MR7gfaBBPt_O_jCm8kg_e5
X-Proofpoint-ORIG-GUID: fJuuksgHC8MR7gfaBBPt_O_jCm8kg_e5
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23c970 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=V-pzKxNpYlKBWnnTWEcA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170046

On Sun, Dec 13, 2026 at 3:32=E2=80=AFPM Shawn Guo
<shengchao.guo@oss.qualcomm.com> wrote:
>
> Until rpmhpd's sync_state every vote is clamped to the highest corner,
> for both the active and the sleep set, so that hardware the bootloader
> left running keeps the rail level it needs until its driver takes over.
> Nothing the bootloader leaves behind runs on the NSP rail. Its only
> consumer is the CDSP, which Linux boots itself, so the clamp protects
> nothing there. Yet once the CDSP's proxy vote touches the rail, nsp.lvl
> is pinned at its top corner until sync_state.
>
> On X1E80100 that breaks the CDSP whenever it is booted before sync_state.
> This happens either because a consumer of rpmhpd has no driver and
> sync_state never happens (e.g. CONFIG_VIDEO_QCOM_IRIS disabled, so
> aa00000.video-codec never probes), or because the CDSP is booted early
> from the initramfs. The CDSP reaches "running" and announces its glink
> channels, then stops servicing the apps side without raising a fatal or
> watchdog interrupt:
>
>   qcom_q6v5_pas 32300000.remoteproc: timeout waiting for subsystem event =
response
>   qcom,fastrpc 32300000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1=
: failed to create endpoint
>   qcom,fastrpc 32300000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1=
: probe with driver qcom,fastrpc failed with error -12
>
> The CDSP votes NSP through its own RSC, the same way the GMU votes the
> GPU rails. Commit 89625a08484d ("pmdomain: qcom: rpmhpd: don't clamp gfx
> and gmxc before sync_state") excluded those rails from the clamp for the
> same reason. Exclude nsp as well.
>
> Tested on a Lenovo Yoga Slim 7x (X1E80100) running v7.4-rc6 with
> CONFIG_VIDEO_QCOM_IRIS disabled and the CDSP firmware in the initramfs.
> Without this change the CDSP wedges on every boot and /dev/fastrpc-cdsp
> never appears.
>
> Fixes: 3a39049f88e4 ("soc: qcom: rpmhpd: Use highest corner until sync_st=
ate")
> Cc: stable@vger.kernel.org
> Reported-by: Lo=C3=AFc Minier <loic.minier@oss.qualcomm.com>
> Link: https://github.com/qualcomm/fastrpc/issues/434
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/qcom/rpmhpd.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/pmdomain/qcom/rpmhpd.c b/drivers/pmdomain/qcom/rpmhp=
d.c
> index 3f50e7d5dd10..ab0565bd1220 100644
> --- a/drivers/pmdomain/qcom/rpmhpd.c
> +++ b/drivers/pmdomain/qcom/rpmhpd.c
> @@ -1006,7 +1006,7 @@ static int rpmhpd_aggregate_corner(struct rpmhpd *p=
d, unsigned int corner)
>         unsigned int peer_active_corner =3D 0, peer_sleep_corner =3D 0;
>         unsigned int peer_enabled_corner;
>
> -       if (pd->state_synced || pd =3D=3D &gfx || pd =3D=3D &gmxc) {
> +       if (pd->state_synced || pd =3D=3D &gfx || pd =3D=3D &gmxc || pd =
=3D=3D &nsp) {
>                 to_active_sleep(pd, corner, &this_active_corner, &this_sl=
eep_corner);
>         } else {
>                 /* Clamp to highest corner if sync_state hasn't happened =
*/
> --
> 2.47.3
>
