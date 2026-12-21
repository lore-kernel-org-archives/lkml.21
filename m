Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841406;
	b=dOG3Xs78GIAzLFdSNd1RZ374JC7/V80/M3Cx/1bVXH8PzItXA0S7ei5wxSHlDcyvUGU0
	 rTDSD/EUNemoRYJVsdkpKl3H/NU9IuvTocN2tuMLo6FQbKu9Kt+JZq7eRmr2bha5V2PIN
	 Idf3fhyZFWRMhqWmF1fTMNsYbKu95n+uyQqcONMUmWZ+dCa1lBa+C35UtM+D5J8eNEpjZ
	 7gs14jibtylRL49nsteSsfkg21no/gJ0JXHcukea+wTxEgK/+0ncmGGGxGk111oVXXXWX
	 rK1KTS0zrq7mAM9A07P2SUWcVpsxkja17SX7KyYX0fEZUDIU3kIHQ8f5Z1EwGMVMi1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841406;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=03Oeiw0bhPHSevcfBK0ptqiDAz0bvgttNk5nZHDlPic=;
	b=C7PvcgciKGzJWR9fTV+wW3LnKrUc+N+tVRGWuZlt50FORJRHX32PKHwBAZOhK1lwl/Sb
	 zUb0uMUBcYG2RFlE76qY87PZNQzZ04X+D3GfbNKCHwilrKUWuPpSpQfqKjCbhHeL43zjz
	 uiVzGfXRSYpaTHqdFaMftNuH8U7t3kyoxYd45dqu+4lAQYehjXjodmlwe9q8atmoA7GxA
	 afd1xc/tVixflUSok0Y4b6e2SvhOf/URWEQ/mI23zERNqHVZGPKoQGKfWqVuNHfBWhSxn
	 ez8+d1doRm1PlhARqScRRfiFOeggrt8N7JwIYFGZTQPtsSQ8egdXZN5sQ/IwgHF3b1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfjmvZeg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZXWDyCD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1262606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1262606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WfjmvZeg;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jZXWDyCD
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pE5l2421180
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:23:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	03Oeiw0bhPHSevcfBK0ptqiDAz0bvgttNk5nZHDlPic=; b=WfjmvZegHulMFq7M
	PfhbQzZjEI+qs9fvQtfuWwMwr76cbX6ZoJYV/XKmiWw1AhFSqU0aikV0BPURbZRI
	cr1rCEshwM4BZPS5jVpcLhh3QJm8FUf5Rlo3g3uRuXM1kAnzbaAkDGLlENSP0gR4
	Wvu6pqB8zIgzZbL49yiwUM7RJGbz1eyUtD/mPt2LU/6dQrqJpl8EbdPiDup5tb10
	jY2cJrWaRBqfkQbi3i7zrGh1GnYxXFUJTID7/9Rc3fU2/ZbC4wV1Utx1W5/du9bV
	9LvQNOSCxcwqWcIlsfAbhve0n1i9itAsToV3QJAW/NuHamfOZeEmwQFezjDPxtE+
	gYqkUw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jrb81-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:23:24 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37d7so967254585a.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:23:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797841404; cv=none;
        d=google.com; s=arc-20260327;
        b=URjqCt9azaHXLD/wg5UQgAUDNeOStQlW8mGL585z+YN46rOoE9yI5RL7sd3mRQUrlH
         GhvXGtvW3HcOesHvPH+wj4i/TE/9rQKlYRhscaie+RZpmQI3pLMRC+GYt5BlGT6Gaq0S
         PBMPIY0PITe45W8tm6V8BGh3uwNqjZIcKX14YqrjDHFyno+OqdwVUhO6MaLz50XNDIuw
         p2O6OdKn/inpyyqAH5+TlazEjJKmZug6PW4BoIlKfH1nfZOLqz7Z0YFa0frW/EhnIkLK
         dj2IOoJ8IMFbX8xT17z2UhBZckz5G7S/3r/7sXzrZK3pMi9ZsZIceBV3o9UWxhSTi0LU
         Wk5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=03Oeiw0bhPHSevcfBK0ptqiDAz0bvgttNk5nZHDlPic=;
        fh=mKYyKYaSYvNIxT6zGSmAzVwewmGqRKsq/hVrNRHq0Io=;
        b=eoaP6TvgsURghi1k96yl3jWZKZPhf33E8AIwxihLduwpWLvldeor78ip4bdc3LBmbS
         T/Bu6vzhOrRknPPdzNKhExmS02H53O3LXFAruMHiRE9i3uhdRX1YIZm11ppKddr2HqKe
         CMOx53fzhwOfM8WY4ZeBbxso3y+netMnwqugOT/tayLXGtD7UqxYRbRACg6jt94P4VS7
         P9p8jRG2KHilQS10K1Lakp4EDHz+XwD55wZnArkPo2ZhfW4+qKqelG/E5zIdJ0wFEut2
         SrFCfrMIqnPGpwk2LoL2EWB6oJF9WFTYpvFjnoaCJpRly2tnbaC5Jf1F8JVHmINhNv0n
         TnOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797841404; x=1798446204; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=03Oeiw0bhPHSevcfBK0ptqiDAz0bvgttNk5nZHDlPic=;
        b=jZXWDyCD+hcKiHNCJL3SBOvZrj1brQ2EWWUru3VZtxU1djL9tQNS8wtUTC4lDWCcdI
         oUl5rMTBm+LshTuyuv9vwAVdtR69axJ8+CWe2m0PTjJTggcIEHqyxTwRi0970yxkCB69
         7dKvhoslikUG0A5uUPJbED96KkrvcMsc/R/5POw2m+2uG0wCW2MeKnrMYgrEGb52DrVf
         J/F45QHifzO36W8mMLHRuWF5qS+PZezHkPX8FZINUZyxqHhxbXfP6D2yuJ/lsYjNHyk0
         jXTlr+CFnawhtbIuEB3iQFYf91e73a3zyWhYyL62rrBetk7x3IHXttNdVRg0bX+btBse
         1v9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841404; x=1798446204;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=03Oeiw0bhPHSevcfBK0ptqiDAz0bvgttNk5nZHDlPic=;
        b=Noq02EOheWjDVUV2PCeV10MLMA0JB/ki3x823JbGKKw6fyPsUtRAt8hyrVV2DlN7dV
         o2iig6H25C6kbosYE5Nm777R3xOlkxdC9VtbYZVkaqTN8aRp+++itdgJL4TF1Xe5S39T
         RM0Fuq9UyToqnoKP2srbSfxKSHmK3gV1cKdzsLV+m9EEMH/M/IugODMx5EccV9juVY3f
         O38F70dypTQo0dJPgQ2KfWWxVE+sLzFcSuLhWQhDXYlWYkd5/ZxyMxzb7enLkbW0xp5r
         517mSCdgFfurU5w9MIAkVTsFFQRif69MBgtMIq8r005N7XeGTtq//lvdO7jnh+RTdeJ/
         G5uA==
X-Forwarded-Encrypted: i=1; AL+hErFt0qq8AXmpqgHPQlYdJ5gGhYiQtl+ixVKLKCIR4F0V7yuMy2AZsMi+M7oVOX9WFmuAn/Pm310nAnOLOos=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzgYgQuo5GrDFRU7pjJCewANBuJ/mfIJZIovyxkcnoyP/9fza3
	+y7W/3T1vlwbAW0rqnXqtZTK24YjlmszRDcLo+YazUACBZW7QIlMelxTQY0ASOA8kcmgJxXxeDz
	MjGu4hsu1EuwX7lkzsbog6vBZc0GxMXo8K60x1X54swuYuhm98i1ITMrKPjSITJoxl6Ila8nNau
	ZTjFgaYpkGajLoBZ/EyYDftz0EBNTGopJqvVSOPPwt4w==
X-Gm-Gg: AZFdTZehLldF+zhTRzkPFq01mjSkKhFEEBJg2EGWUC8zCw7jnZZUUEVsf483jFy710r
	TBETKxS+KXbEhV013sVu2lb6kZBOxp6T49X0e2m5JXhxBhUMk1sIxbJPqja8EgvIa38HQtwpcQW
	+9NVMHYP/zI4cvWwNpasnyoa8kfTvV3K0srHiKRWYpnTKbftF6i0t17cUY9fPujeqiEDcc5L10W
	Y1uE7AqwcvffzpA/8hUXbdQkTLzg2Rzu3w/0ebZaWM3RM2zZZe5CTWhNJQ7fMmhJI/OSGsAlHsE
	p2m2AXeGfxO2qGw8OEHHYcvUqt2bjlwo1bma++s=
X-Received: by 2002:a05:620a:4711:b0:94a:70bf:23a4 with SMTP id af79cd13be357-951dd5b7034mr1234644185a.50.1797841404052;
        Mon, 21 Dec 2026 00:23:24 -0800 (PST)
X-Received: by 2002:a05:620a:4711:b0:94a:70bf:23a4 with SMTP id
 af79cd13be357-951dd5b7034mr1234641785a.50.1797841403659; Mon, 21 Dec 2026
 00:23:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209133448.1144601-1-mick@yoxcu.de> <20261209133448.1144601-4-mick@yoxcu.de>
In-Reply-To: <20261209133448.1144601-4-mick@yoxcu.de>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:23:12 +0100
X-Gm-Features: Aa3M54rlH8pTU1h314XouOpKCbqbyy7lUcUmRYy9g8c5WvtNv579u0TQo0BNPyQ
Message-ID: <CAFEp6-0AznE+TQDbeSikisqdx2WeKGjKqW8ZfcmNOoM5XWFL5A@mail.gmail.com>
Subject: Re: [PATCH v3 3/3] wifi: ath10k: report WoW wakeups to the PM core
To: Michael Auer <mick@yoxcu.de>
Cc: Jeff Johnson <jjohnson@kernel.org>, linux-wireless@vger.kernel.org,
        ath10k@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: iQ34LH_Rqlhm_QIy72x2qok9lrkD5vIO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfX6O7QfIL0eWU9
 ALXgYI23ddpGkLk4RuiNFu/gnm7ZYKarM9bRtKv4eDkXMQlqxAt/dzE6QDZ5rQkK0uV0MmQMc6A
 7xFfcUPcej7A7aZUAjbi1OnkTA7xpTs=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28e1fd cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=VuIZg8p9lIojdXLxNgoA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: iQ34LH_Rqlhm_QIy72x2qok9lrkD5vIO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfXx2Ulc5k6zY5M
 SHYpaqiTW1nM42Ps+Om8hwc92pSxQdxoIUQZJCnwxF4MUnW5QL8rDolLSbFt5NQdpniTmirYnqk
 I9xx/DcT/1SAxozP7ccStFnhVsd0Z5iLyCcEY2g5y+8WsbYsJK5gAylDwkCzhbO/sjEo5seG3CW
 w0cE7kdwtRk7FCGTKRRDLIOea3Y7HIpo4dq1Jgtqk6TDPu9Pqdgf6WSkP56MzQ5CjVHC4nzB55l
 1Xgiub7mLZG6gqE8DHwtQKRF+jAx8ju31ttfJ8aaHy0E5UwYSYy4gFITnQuBK1ROjMjd7R21+Hf
 VAEnHJ13kCrcP80KftwAbRkFD1BYXsYgqwfOn9v4wJdE6gJQVawWxV+tAdJOJP3dyzvZfiWXL7z
 ypvWoXDljdXK0Oq4VLcuU1DowSW4VxbMLqHMP0j5ZUXacvnwZnhvDTvY1tGTEH/rJ6PzV4C6g2T
 1WXyPVbUjd7gc643QhA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210023

On Wed, Dec 9, 2026 at 2:35=E2=80=AFPM Michael Auer <mick@yoxcu.de> wrote:
>
> ath10k does not report a WoW wakeup to the PM core, so the wakeup
> source of the device never counts it, and user space cannot tell a
> network wakeup from other resumes. Plasma's powerdevil, for example,
> checks the wakeup_count of each wakeup source after resume. It keeps
> the display off after a network wakeup and turns it on otherwise.
>
> Call pm_wakeup_event() when the firmware reports a wake reason other
> than WOW_REASON_UNSPECIFIED, which it uses when the host resumed for
> another reason. iwlwifi does the same since commit 06ae2ad413d2
> ("iwlwifi: mvm: report wakeup for wowlan").
>
> Report it before completing wow.wakeup_completed. Once the resume path
> continues, the system resume can finish and stop counting wakeup
> events before the report.
>
> On a OnePlus 6 the wakeup source of the WLAN device now counts WoW
> wakeups, and powerdevil keeps the display off for them.
>
> Tested-on: WCN3990 hw1.0 SNOC WLAN.HL.2.0.c8-00050-QCAHLSWMTPLZ-1
>
> Signed-off-by: Michael Auer <mick@yoxcu.de>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
> v3: unchanged
> v2: report the wakeup before complete(), also on the parse error path
>
>  drivers/net/wireless/ath/ath10k/wmi.c | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/net/wireless/ath/ath10k/wmi.c b/drivers/net/wireless=
/ath/ath10k/wmi.c
> index eca6bb189577..e12fdd5aabc8 100644
> --- a/drivers/net/wireless/ath/ath10k/wmi.c
> +++ b/drivers/net/wireless/ath/ath10k/wmi.c
> @@ -4665,16 +4665,23 @@ void ath10k_wmi_event_wow_wakeup_host(struct ath1=
0k *ar, struct sk_buff *skb)
>         struct wmi_wow_ev_arg ev =3D {};
>         int ret;
>
> -       complete(&ar->wow.wakeup_completed);
> -
>         ret =3D ath10k_wmi_pull_wow_event(ar, skb, &ev);
>         if (ret) {
>                 ath10k_warn(ar, "failed to parse wow wakeup event: %d\n",=
 ret);
> -               return;
> +               goto out;
>         }
>
>         ath10k_dbg(ar, ATH10K_DBG_WMI, "wow wakeup host reason %d %s\n",
>                    ev.wake_reason, wow_reason(ev.wake_reason));
> +
> +       /* UNSPECIFIED: the host resumed for another reason. Report befor=
e
> +        * the completion, so the system resume cannot finish first.
> +        */
> +       if (ev.wake_reason !=3D WOW_REASON_UNSPECIFIED)
> +               pm_wakeup_event(ar->dev, 0);
> +
> +out:
> +       complete(&ar->wow.wakeup_completed);
>  }
>
>  void ath10k_wmi_event_dcs_interference(struct ath10k *ar, struct sk_buff=
 *skb)
> --
> 2.43.0
>
