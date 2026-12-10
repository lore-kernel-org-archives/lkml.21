Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914715;
	b=pU8cBB8ORgTXEWUJ3mkHlNDdqS4fS4w2FL+GPf5ZW4cIPUIf/d6vcoc2sSjn5QeSGz4o
	 6FzpBKLE7r+le08VhPjCcH92S7hQWeHLdWf0rs1pAi7r34DQZceUzoJEjnILmRZ850k5n
	 okQkyFLPKTrPrizJ1ybnOtugaKnicxw4hihxGdS5Vzw1ThVOEzCeBJNWeF3JNwI1XoTTp
	 oE6uiBhxtonspUKrkcaqy208GWU1WPnbCfr5/qjEzqlqYTWeTmXrIlTn2pdb6UB+yT7vh
	 AIe6+s4etJi0FPFB/LF7IReg75mdbmp3Sv/yGJa3KuGgjg/2NIxem/GdHm245mAI8Tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914715;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nBRct1mlc4+fwABGlyZ8cjjJI+Kff3UuApaSGp27BHc=;
	b=Q1ZQuHRYZ1Lfv8lNwQ/My4lEwqlvaNg3J+h0cvMMbGm896SoDgk3+ENLR+WlTN7zwIL1
	 Xdma3jGt1skNFkV6rk34lveNS4nENAnEtW26WMCteEZU4OKMkGoExJqKfILQuyY/t9Foz
	 UP9um47qQiJd9UTfIgQmqUP8QYfqniPAxFC+DEPv4eFjcHRJ4lelUIn4tr+CJVG2yFBcb
	 nuYEwL8ciBodbC3qG5d5AZUxOySrIs7bLTbKLL8qyo0vaGHV2vEX4cLqQpikGYdSpKBZm
	 k2kBXqWfwj9QwXDsPdJtXjqmb8vPMz0RqELDHQ1MGBnung2gV+HPzJv42+hblwWu+SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ajCPhWEL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EBvJw9Ac;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DFEC60A2610
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DFEC60A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ajCPhWEL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EBvJw9Ac
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAC0fqX4012988
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:58:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nBRct1mlc4+fwABGlyZ8cjjJI+Kff3UuApaSGp27BHc=; b=ajCPhWELOTQaWJyi
	AIQ+8gsBkn0llzS1H3839pJ/PZNpwG69wyJbhXdeZSGShj/OkpcB/xfC+9QYVyfy
	GqopbgtjQjGroQebPSe2s5v8Ae4XChRI9+piZTYyyGErPgshOaxx0EtET58x6zEB
	0QoDZx99DVQe6qA+/VlaL7BayQr6RE55gWmm3i0F+4cbBQG2nXjaUJyLF8sce+a8
	SG0PVXdVH3qEwWfN1H9Ok+YWRcY9jyhx5XTLOeda6KOz7vkuVbv/ywN0u97GUgen
	Fq7QSn0heXUR5uXhvuqdJtvyekrH7NukUJ/aKy4fiOEhikt8UlucHoFnPcK6U5kL
	wybALw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje9y8c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:58:33 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e386028a0bso2248338b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:58:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796914713; cv=none;
        d=google.com; s=arc-20260327;
        b=O4tNA0ZdIe1mC7l7lPn+n9cejgGjkK/t42u5XQTcj62OS9fKl0JHvlRGs7Bo0JShsj
         aiZMTFPlgD/BmC472dGWNEXlYdV8NEAyo1esvHDGBp1KoRyiGqlClKozInRykM6NdiUE
         qOZROjFpw2JV/WDfLKw79nXwy0MhNY274DSuGZeLj6tyLkoiD4vA4Uu+FJ908jrgSALr
         eBuTGvHUg1IsQaGtVp3Vm/Y7LHiD6ZRBKDI4qYeyPF2ViWkLzAhYcVwF/drUdQE4T4l9
         x6RgjgyY/ML0FS83VRdKBulYdrf+gcqo9Urk2iSdvyqu6Ivyp4QYX6hkBuoAkEIzkOrM
         cafA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nBRct1mlc4+fwABGlyZ8cjjJI+Kff3UuApaSGp27BHc=;
        fh=X3XljZKAmTP46r4mmvI0xKYH8veQoYKJNRxYySR2RyE=;
        b=XNgzDC/ndSPWWmzSQhOZvLbq1VnQ5kN1yEmBGkGrVxe4tnPsEardnd3ByZ8TuhwKM+
         2NeIFWoEN3lnQ2L0HYw2/1KIJ3uVZLbXXey8EE0PIkL0ayrxsUGP0grPoDhEDijhZhCO
         jv0i1kAmCx/bW0wZ/xwT+B/G3hjFDmP/BVEOshrhNPbn+gqoRlwpmMki+Pvk7zzVTros
         dcTtvoc5Bcrg5j6oOLWuRveh+NU9Sv7mgTamwsmqbD6Rnc6eycxqvfYn8qfQXaTEQL5M
         ajtaZpHNygyM+Ln14LoTwVAKDtN8jWRf7ekN7Tmz6Un9RWFVzpA1tZXZVMw3Bjox0Ijj
         +Aeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796914713; x=1797519513; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nBRct1mlc4+fwABGlyZ8cjjJI+Kff3UuApaSGp27BHc=;
        b=EBvJw9Acp6pC7JVV0RuHbIUY7zWxPBKvNQD/eloimYmywY4NZIF7VMYQ9bm6zFJ9F3
         CymjyWXMy+hSzXrK5yuRHvpUmJQ5n3knV5bd3iwF97YBMRunaUs3xvvswM1bdgwTvk2g
         oEsvh856XE+iCofpRqiqlYd7MQ15RpNRCxviMfArjpBNCABxm/1lgW9F0MBs7Kdgnaow
         pf+wdWRxVIHHz+KBcV9V67oLqEXZPcWVP9gS78+KfeVkGQzkEZoFM/utQt9PbUyTCJum
         ex8rC35WoKadR3NRvJmAcVeMYu6sLPaIdILDnfFxdF9vDzehK108qeF38M/Psu44KQaG
         l5rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914713; x=1797519513;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nBRct1mlc4+fwABGlyZ8cjjJI+Kff3UuApaSGp27BHc=;
        b=bOUhEnhE9kDr3qDQtngCrG9DVUEdVSqpWmI2HX63U02AJfmBG+jqPqlcvoPuw1bDYY
         N8j9VIIJs9F1KnOXUqxCkBD+0SJ0ir8TZRhqtMiSg0a3nj6ij1w8PW65C5e3mrhvu0/g
         ecBhejxTcHLlUsUTKkQ2Sj2fklaSHJ3AtSVjKB6hj0NWTV9K3yI212rFbQnWTJjn2lrF
         2RbTMtNZu7v3vx1Wa/OVUWGPicqYm10GZyqrmBtboyiBKloKA4RShFvJwF55Zx6Ai8hJ
         uppAd0iEoNHOzv8nLW6QUHacjF+1K39iAB32L1vC5yd1JHa8bxdOpJuvTxbEUPrIuby+
         AS5A==
X-Forwarded-Encrypted: i=1; AL+hErHWjfBJCOexoIZINDAzmV1fEK3/KeFaKw6Htk/hPAiWMTsqB4ur/gR78WcATVpUvz4Tldbc9faM4yAwRc0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdLE61kieA279kaAnD61Y3LMFPj2BjMBk4ANAycoRcggsAAotN
	8PTlYBlqzqqrLrbIt0Khbo5Dc4rmjpsthBBPyEmgju5NGQh3Jq3GwdtGe/rvpZnqCcb+w43alnI
	Rw1vkHIjmyCQ1UuVhUBuia/wujgCuILaxmnNV9BUBfgVHHfx3Rmh4dM1BpfGEPZBQC3aTFKdlJJ
	Ls8Zd6thylKRY5kznBm38+5NVF44lmhEbXgWHS3ApO1Q==
X-Gm-Gg: AZFdTZfgbbIOF4pdnKTNJ06qqRsnYzTxU0rnNTd73ZXMlKbLNEBHErDj2jIFAK0lRAF
	xwFX8moJ2ekIs3zMg3cB/Z478sJETR04fAkaD1RxLVoPWni2KjmVcqcju6N5zzbeHupNL1QgxvE
	onnB2nEFjJUHz34IVfwoJAxm00gxqk0zLdKtIv44nYpfXKbrX3tUFfErQWeQ==
X-Received: by 2002:a05:6a00:2383:b0:8e1:851a:3c97 with SMTP id d2e1a72fcca58-8e5003a27fdmr6997258b3a.46.1796914712468;
        Thu, 10 Dec 2026 06:58:32 -0800 (PST)
X-Received: by 2002:a05:6a00:2383:b0:8e1:851a:3c97 with SMTP id
 d2e1a72fcca58-8e5003a27fdmr6997211b3a.46.1796914711838; Thu, 10 Dec 2026
 06:58:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125000349.3385325-1-briannorris@chromium.org> <20261124160343.v2.3.I42273470eab028b2ae2e128d338783b5bdcb4e55@changeid>
In-Reply-To: <20261124160343.v2.3.I42273470eab028b2ae2e128d338783b5bdcb4e55@changeid>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:58:20 +0100
X-Gm-Features: Aa3M54qMXw4shmL32EhtQ8-PBYzSJcYcrtjHE-43a0XAbyAlTssH9950dh2T_JM
Message-ID: <CAPx+jO_Pjjqu3usy1XczyvMOH-Q+tgkZZF5xfTBpxFDJsAAgiA@mail.gmail.com>
Subject: Re: [PATCH v2 3/9] pmdomain: google: Add CPM power-domain driver
To: Brian Norris <briannorris@chromium.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Peter Griffin <peter.griffin@linaro.org>,
        Tudor Ambarus <tudor.ambarus@linaro.org>,
        =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Radu Rendec <radu@rendec.net>,
        =?UTF-8?Q?Jakub_G=C5=82owacki?= <jglow@google.com>,
        linux-clk@vger.kernel.org, Douglas Anderson <dianders@chromium.org>,
        devicetree@vger.kernel.org, linux-pm@vger.kernel.org,
        Mariano Marciello <mmarciello@google.com>, google-soc@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1abe19 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=cm27Pg_UAAAA:8 a=tD_RTJTfoGpxSQ6_fQ0A:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: V8aVEp9p_6Om-tDGlIitbWzWCBbI6VW4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfXzSAtgpYd6exL
 4EAghBdeO+g9QjI5dYm4/EunJ/dbt7B89mGUyIGSkRkiyZ4CN/eLEH/BPyrW71o1wyDVPCYDFbS
 Cyr8e/qCvmmDaBe4eWXmoeLLLYXR6FRLFwZsP8A8rj7BORaNxI7XsbQXduS/SBfa8AvG8j4eAAI
 5UjDBXdAoMhYBUHvVgll2ASWoY2br0Bdod8dkIlU7WzuE1ulUEymDf7hL5m2Xpyf8chUXqbFRat
 GIguaVHwmReOqnB7qTMYTHHYsqP7+6reRmFD5/ox6ah3FLrUS4XSHAUxpm+fHGMLZHao+IcPL6h
 j5gXwtBhNhdnxLobfYCLP1sAkoWs4E+wkZAAMm+yH64QkJzGsJsvfQDt1hQUEOPmWqXYDIihRb4
 Sb+FHFzbs6Zz4dTIm1GjYMb3ejNggcK8qtAaF/zDXfq0QY3Qbhe4qsjXMO7lo0/UFkP7aCZRzV9
 DB8D6PTYtayleAq6wvQ==
X-Proofpoint-GUID: V8aVEp9p_6Om-tDGlIitbWzWCBbI6VW4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX7YgRMe2h9KFR
 9jXlbr2kX582udDhNW/IXb283NXwSObHUC4KbH6xHw+KM3qu+TUaNU7+pAMj7vZgABKEMegEcyB
 sXPyWM0qpkCOvWnUcoe79GN0n6AeqhE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100059

On Wed, Nov 25, 2026 at 1:07=E2=80=AFAM Brian Norris <briannorris@chromium.=
org> wrote:
>
> The Central Power Manager (CPM) is a co-processor on the Google Tensor
> SoCs, as used on Pixel phones. Among other features, CPM manages most of
> the power domains on these SoCs. We talk to the CPM over a pair of
> mailboxes, and we hide many of these details beneath a
> cpm_send_message() API.
>
> Tensor SoCs consist of various regions called Subsystem Wrappers
> (SSWRP). SSWRPs and their sub-domains can be powered on and off by
> interfacing with the Local Power and Clock Manager (LPCM) associated
> with each SSWRP. Thus, the power-domain mapping tends to consist of a
> "LPCM ID" (the SSWRP) and a "subdomain ID", although the mappings are
> complicated enough we simply expose a single "power domain ID" in the
> device tree binding, and figure out the rest of the details by per-SoC
> tables.
>
> Most of the complexity in this driver is in the hardware tables, and the
> mappings between domains.
>
> Because it may be useful both for reviewers familiar with the downstream
> Linux support for these devices, or for future developers looking at
> adapting/improving/adding further features later on, it's worth noting
> some major deviations from the downstream drivers:
>
>  * Use auxiliary_bus. The whole CPM-interface structure was reworked for
>    upstream Linux, so rather than a bunch of DT nodes and platform
>    devices, most/all CPM services are simply instantiated as auxiliary
>    devices from the CPM driver, and share the same CPM DT node.
>
>  * As a corollary to the DT restructuring: we eliminate the use of
>    per-domain DT nodes. Downstream DTs would describe each power domain
>    as its own node (with #power-domain-cells =3D <0>), and a variety of
>    custom DT properties ("irq-safe", "always-on"). These are all encoded
>    in the driver's per-SoC tables instead, and devices simply use a
>    single cell (power domain ID) to refer to which domain they use.
>
>  * Use devm more heavily
>
>  * Drop 'no-auto-resume' feature. This was a Pixel optimization to avoid
>    excessive power-on latency during system resume. It required unsound
>    overrides to basic genpd functionality. I assume it should be
>    replaced by more aggressive use of direct-complete eventually.
>
>  * Drop CPM_LGA_LSIO_S_CLI_GPIO_IRQ_SAFE_ID,
>    CPM_LGA_LSIO_N_CLI_GPIO_IRQ_SAFE_ID, and
>    CPM_LGA_LSIO_E_CLI_GPIO_IRQ_SAFE_ID. They were not actually used
>    downstream.
>
>  * Drop debugfs test helpers
>
>  * Replace a downstream "GENPD_FLAG_ALWAYS_ON" (but only during system
>    suspend) feature with simply applying GENPD_FLAG_ACTIVE_WAKEUP to the
>    SSWRP_AOC domain. This domain is for an "Always On Compute" subsystem
>    on the SoC, but it also can be powered off temporarily for reset or
>    similar. Any drivers for this component should simply manage its
>    wakeup status properly, to ensure it stays "on" in the appropriate
>    system suspend states.
>
> Signed-off-by: Brian Norris <briannorris@chromium.org>
> ---
>
> Changes in v2:
>  * Move pmdomain per-SoC info from .h to .c file
>  * Remove custom pmdomain debugfs 'state' (get/set on/off) file
>  * Restructure pmdomain SoC tables for simplicity and readability
>  * adapt to cpm_* interface changes (devm_cpm_register_rx_callback(),
>    ...)
>
>  drivers/pmdomain/Kconfig                  |   1 +
>  drivers/pmdomain/Makefile                 |   1 +
>  drivers/pmdomain/google/Kconfig           |  14 +
>  drivers/pmdomain/google/Makefile          |   3 +
>  drivers/pmdomain/google/cpm-power-lga.c   | 365 +++++++++++++++++
>  drivers/pmdomain/google/cpm-power-trace.h |  80 ++++
>  drivers/pmdomain/google/cpm-power.c       | 458 ++++++++++++++++++++++
>  drivers/pmdomain/google/cpm-power.h       |  42 ++
>  8 files changed, 964 insertions(+)
>  create mode 100644 drivers/pmdomain/google/Kconfig
>  create mode 100644 drivers/pmdomain/google/Makefile
>  create mode 100644 drivers/pmdomain/google/cpm-power-lga.c
>  create mode 100644 drivers/pmdomain/google/cpm-power-trace.h
>  create mode 100644 drivers/pmdomain/google/cpm-power.c
>  create mode 100644 drivers/pmdomain/google/cpm-power.h
>
> diff --git a/drivers/pmdomain/Kconfig b/drivers/pmdomain/Kconfig
> index 5341dff669be..aeda621411df 100644
> --- a/drivers/pmdomain/Kconfig
> +++ b/drivers/pmdomain/Kconfig
> @@ -6,6 +6,7 @@ source "drivers/pmdomain/amlogic/Kconfig"
>  source "drivers/pmdomain/apple/Kconfig"
>  source "drivers/pmdomain/arm/Kconfig"
>  source "drivers/pmdomain/bcm/Kconfig"
> +source "drivers/pmdomain/google/Kconfig"
>  source "drivers/pmdomain/imx/Kconfig"
>  source "drivers/pmdomain/marvell/Kconfig"
>  source "drivers/pmdomain/mediatek/Kconfig"
> diff --git a/drivers/pmdomain/Makefile b/drivers/pmdomain/Makefile
> index d7aee13ae571..608555ba5990 100644
> --- a/drivers/pmdomain/Makefile
> +++ b/drivers/pmdomain/Makefile
> @@ -4,6 +4,7 @@ obj-y                                   +=3D amlogic/
>  obj-y                                  +=3D apple/
>  obj-y                                  +=3D arm/
>  obj-y                                  +=3D bcm/
> +obj-y                                  +=3D google/
>  obj-y                                  +=3D imx/
>  obj-y                                  +=3D marvell/
>  obj-y                                  +=3D mediatek/
> diff --git a/drivers/pmdomain/google/Kconfig b/drivers/pmdomain/google/Kc=
onfig
> new file mode 100644
> index 000000000000..e2a9bf0a7c82
> --- /dev/null
> +++ b/drivers/pmdomain/google/Kconfig
> @@ -0,0 +1,14 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +
> +config GOOGLE_CPM_POWER
> +       tristate "Google Tensor CPM power controller driver"
> +       depends on ARCH_GOOGLE || COMPILE_TEST
> +       depends on GOOGLE_CPM_MBA
> +       select PM_GENERIC_DOMAINS
> +       default ARCH_GOOGLE
> +       help
> +         This driver allows clients to power on/off power domains on Goo=
gle
> +         Tensor SoCs via the generic power domain framework. It uses SMC=
 or
> +         CPM mailbox array to request toggling the power domains.
> +
> +         Say Y or M here to support CPM power domains.
> diff --git a/drivers/pmdomain/google/Makefile b/drivers/pmdomain/google/M=
akefile
> new file mode 100644
> index 000000000000..5e6a0530122d
> --- /dev/null
> +++ b/drivers/pmdomain/google/Makefile
> @@ -0,0 +1,3 @@
> +# SPDX-License-Identifier: GPL-2.0-only
> +obj-$(CONFIG_GOOGLE_CPM_POWER) +=3D google-cpm-power.o
> +google-cpm-power-y :=3D cpm-power.o cpm-power-lga.o
> diff --git a/drivers/pmdomain/google/cpm-power-lga.c b/drivers/pmdomain/g=
oogle/cpm-power-lga.c
> new file mode 100644

[...]

> +static const struct cpm_power_domain_desc lga_pm_domains[] =3D {
> +       [PD_SSWRP_AOC] =3D {
> +               .name =3D "sswrp-aoc-pd",
> +               .type =3D CPM_PD_LPB,
> +               .lpb_id =3D LPB_ID_AOC,
> +               .flags =3D GENPD_FLAG_ACTIVE_WAKEUP,
> +               .on_at_init =3D true,
> +       },
> +       [PD_AOC_CORE] =3D {
> +               .name =3D "aoc-core-pd",
> +               .type =3D CPM_PD_LPCM,
> +               .lpcm_id =3D LPCM_GENPD_SSWRP_AOC,
> +               .subdomain_id =3D SUB_AOC_CORE,
> +               .on_at_init =3D true,
> +               .parent_id =3D PD_SSWRP_AOC,

I think it's better to model the PM domain hierarchy properly with
separate PM domains/genpds. Moreover, we have generic power domain DT
bindings to use to describe parent/childs domains, I think it would be
better to use them rather than hard coding them here.

Please see the power-domains-child-ids DT property along with the
genpd of helper function of_genpd_add_child_ids().

[...]

> diff --git a/drivers/pmdomain/google/cpm-power.c b/drivers/pmdomain/googl=
e/cpm-power.c
> new file mode 100644
> index 000000000000..e93013188aa2
> --- /dev/null
> +++ b/drivers/pmdomain/google/cpm-power.c
> @@ -0,0 +1,458 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*

[...]

Kind regards
Uffe
