Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002558;
	b=ucDY8pq5XIx9TaRKFUwew0OARubvj+HT8f+eU7Cqs0u4lJZUGaOWralzKx3W4ui4OHLh
	 T5uE8rC38z67CF4PjUp+OE1xpI8fT+kS43d6ynZEJx4a1Ba4yjILdzzG11YL6I+70nSel
	 5JXp4t289GRhaK8XWfevbXOnRyIbpHRvKOnjjA0cvr0kShjzOx5R8paLBxJXiO/EGgXuG
	 OdR5+EjfDooXizcPQq0dZnbIXrC7oSxhBo62+qDkZcd+KFeHg9/oTDYsLx9RT1yKrkiHW
	 ZYhNNcE9wCcqMbECjXZRBkI2e/SQfdZzUts3VwrJIwn5TOEOBf38bjgZnrVAOWENtRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jIw8jku0pzB2Ubu6WJnBNKB6cLx/EBCJyhEI5h+LrrE=;
	b=YSIQmICko9RtbXgRfO6YOoBblBXg1/El1gaIHVu3u04oWgur+mvkIQbd3XE0KodYUe9e
	 2AuR+Lj/aLWjUCPbBoQbcVY+pe1+AeDDXxkteYRL1LY0mmhgn9NguWP1tTv1iRMdHhv0b
	 lH2s3kCDQjdEToWB2pTsJ56t5kYCH79TGzAIEdoNg+tqGDBHXaBhbpwgVq3qJfJGO6gkA
	 53GEkWBLgihxPsSfpZ0sMISsH+sIhjd3W3sAslZTJ+bZuMLQ8io7WJtL9qxBDSGqTXSW6
	 WF0CR2yGa9wB85wA1uAxi+tdslBVQrlerVgINVj+/LCaZ6mw+4aVabDTdAKJcuKgoLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lrnf6MNZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=krp9YNQj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E53606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E53606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lrnf6MNZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=krp9YNQj
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvNN03192463
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:22:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jIw8jku0pzB2Ubu6WJnBNKB6cLx/EBCJyhEI5h+LrrE=; b=lrnf6MNZ/gzFPFEn
	15YAXLD+jE5DasOZia08r7PSm9+RUP9pVHnkLdFkGeeGIqjfZvmFqq36ENCwJhpW
	+ynmStJfBK34WotGuhrouxRxEolS6eOW9fCPpUKoTOSaExqU6EgfOfOAlP2IJoJR
	poiTQDehEpNO0ln/aiOhvMNpPy/Akz0pOgvMPF6qf/e5umoUhcRoyUx93IXAvmm7
	viV+W4uxZlrbzVz0KDDnfNKzAWpY9nxawgkyUdC2JMnRf8jcn9kJy7y758qM3yUv
	X59Ivfw+rOSHu/ksFyWL5bjkPo51F+cPUUjBpbH6R1LVYECVd8p68LesHWSjVK9+
	+pbl5A==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbaxny-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:22:37 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f03d2856b3so87422e0c.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:22:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002556; cv=none;
        d=google.com; s=arc-20260327;
        b=I9mAo19hKY9zjGXLq2iElWeFZESO8PFZe+92BZADIIZqIiYyryTjoBc/UsUAqF9kI/
         WQCpdqfhguHoLg4jPoXHlhOu04MQZV9gNmqiuFA3BzHwWXZJMdVkxcIE2Zd1VvusI559
         H++ogx4kw5djc4Fnwt9wxUHPq9go7MXZZiqaVl+tGF8Uce6YTof4Vj9YWOxsRdLYLxwE
         tMWT6CFefAuj1MuwjP0whjqb2rZvba3lG5V3Mp8xmhEx80edoVz9lngKHMYHQDzqUOYp
         Wy34ianevAKPxWWupWRQmF5T2MzUBnGQllyLfoJ6aSoPn1ExGVIw6balqopJvB/7jHzH
         97KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jIw8jku0pzB2Ubu6WJnBNKB6cLx/EBCJyhEI5h+LrrE=;
        fh=H0L5od5LuIKUgheV/O9ZN3dHCgWSYGXk6+Vws2k319E=;
        b=YSzUAGT32udzL2XJme5Pu6qnb8uD231xcyC2RZW9k57i5Mv6fBwPzw/afduD2j8P0w
         2j8jy7njs5PKPwCnsV8U6Scf1c9HwFcCMDPUr/FdGzYXmMnqj2+/AzRSdjOfW0yF+e5f
         l80HdnyQOI+0+RzzvfnIT7OgROdHEokpBmBWCGpSv/tmuE5rNCu6RTeLqFlPQIEQI6qe
         eR5XtdVulB3VPe8vwK2uONySGIzzSFIe2g+gt8VC1OkqEIX8nyFAAFGWvzQ9//da01cw
         F2c1XmYmIE9m++7ngEi953Ekq8rlfJUViLpLczJB+m8+eLD4ejRolaczmwFZXAp5eJd6
         lSUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797002556; x=1797607356; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jIw8jku0pzB2Ubu6WJnBNKB6cLx/EBCJyhEI5h+LrrE=;
        b=krp9YNQjfiveg4tR4GdFa/D/rNHYhXXxW4pOI58qXeYpE6aSzHxhMM1wGR4aWWdoHG
         1ffO8LzIwHBGcroxdyI1O9gb3OzqqlGKCYe0ilB1NB43KoWrZ8g9woPSuGRk4dLc49k9
         vpf5fVpxtMZXBbaWM6KujadhJ/N0WA7B63nfqYk/3Sl3cpCSo168OpCgNMqkOtB96MXg
         /5oTHIp/F4LuBQ9ILMEtd2ngAhmnw/kpHw05Ork3gQGq6FqSqYEToxsaiBhhGU5gXODA
         3foN+53LCC582ld+rqTi3qaduJTJKvZFM43kvy/1M+ACer5d7ZoBw4IEVKWvs+VQaQ4f
         6ymg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002556; x=1797607356;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jIw8jku0pzB2Ubu6WJnBNKB6cLx/EBCJyhEI5h+LrrE=;
        b=dtFxGI1tNbw3tBcTVBfNxQfffD75nGfVs4A5MJ4GT6Xg1QqUqhFZnKfr5MFO9GjEOf
         rdKR79XDKqqSh1bGimEaiRwlNX8wTAi5VUZM0b5CLUxSNiPeuZ0pFdFWH5HypB2LQK4v
         8WXL7io/dJ8bdAH35rq0JzCBsb3ixo/VuF8F8xZ+xyfzcfpKHWu6dyM16Oijk6tkN6td
         E9O/JDNldapUaHoGkXsESbBIIHTQ5Ktr99zktnRW4FgEGiV4DGRUSLqVKasu8Jukhmmo
         XR6fe7Nz1GWyAbVfG8fvRCy4qOMHLhyibBF8JFCwnHzqdjDb/y2j0/83ySSd2GeRk+SP
         6gsw==
X-Forwarded-Encrypted: i=1; AL+hErGyMmYMedEvrKLSt/u56QxOzS5eF10qn7aNoJBgA/RDYbX8EO16rsVmNZ1wBNgtSSJssdJj79aaWFTu8dQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvPUE99Jwha75KD2YcGbIJE8gP9k+zc795YOxd6Q4P1Rq+EfSb
	i7ajpAPKX8rxH8rhO2bzBtdrh23uJJ4E/J75i7TuvIyNKncv4VyJ5geXtQMwaVSfH4nwKHZ7yX6
	BZhgjgmyxVivoRzjeDs89GqJBAsUe71tb/IxuIuVAUeqlIlXeUKpe8irwXU6/K//RMn+Od+75gT
	TsuCSQHCLuoFloaLjzVR5TxnagE9qIqMcnkC2ECkY1ybf20qDYaH/h
X-Gm-Gg: AZFdTZeJb15e8yWbFvS495XCuSkB7lDUeFO4oB9z3J9RZNCE3Br58QxqaNiXQwIlHLa
	bN9nOiTRWQImZI/nLjPPb50iwwVLSOnRaPJzgqAbnOKA4zg1futR4rvVRLuQinRkcDVWlgLLaKz
	7oz+ZwpZW7LqsGocmw5vwXOFRdoXJf5oIbRd32s4XlqrNoy0efx8GKQSEY12zqP7hsQ4dh
X-Received: by 2002:a05:6122:8707:b0:5f1:7a1e:4ea0 with SMTP id 71dfb90a1353d-5f17a1e51bdmr339186e0c.20.1797002556368;
        Fri, 11 Dec 2026 07:22:36 -0800 (PST)
X-Received: by 2002:a05:6122:8707:b0:5f1:7a1e:4ea0 with SMTP id
 71dfb90a1353d-5f17a1e51bdmr339168e0c.20.1797002555876; Fri, 11 Dec 2026
 07:22:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-fix-genpd-resume-power-on-v1-1-0ef791a73783@qq.com>
In-Reply-To: <20261203-fix-genpd-resume-power-on-v1-1-0ef791a73783@qq.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:22:23 +0100
X-Gm-Features: Aa3M54ocDX5uMiuK3SKZyYCE52bJg1trRh3GfbGcMRQsmo6TSwvyybhV8neqqMQ
Message-ID: <CAPx+jO-WFZtz1q670ub6X-RkSVyrdcn64qgtLcFhbLOnPSeMWw@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: core: Propagate power-on errors during system resume
To: 1579567540@qq.com
Cc: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rjw@rjwysocki.net>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX1p0wF6Q2cD66
 n11EyEYaRcVC2E8KYDavZfk+Xs5nbE8Y3Bu48ULqmb2v1G8n67N2OxXXReF3Dg9KljFLDhqNy0V
 hP1oFlFuJ/OFuiapQev84C2ukZziGa4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfXzXWphp/1MSTu
 M5ZJmILB1NCIn6aTlvLfusfHZsX+PIW2xv/kz7+43SJIg44Iahji4uoghhDIG6XAxh5m1FGz55G
 /3jN3ttIWXSBVszvj8JxZLSefQbMUHq5jO8BSR7sYX5gvqhv1vuOw+9U3n7OK1yzI7NBFFEeR8Y
 qsweZ+W+DGh9Q3gAmKTkGyUiX7Fmln7pEBwS4sQkMHEIybZXu0MAdjW1nBlcSFMFlpCXC49pO+V
 vd9HzQJVk1KKSObpESaxGpeZIl/yH2aT3CRLlgkOkakMb3CYFQ6caftp1tCgHDmt2DooBS3nNuH
 oHLsVrKkQj3JlPJRNpPIHILHHjOHqzro7Egn/YS+Xxg5MFWqzjg1eVgXBjObnTNv8PzfQ+yNDZk
 etck8Bb1EWd0TFGduWlRZfjWUP0a46mqzSs0v3qQpgPWbpawxM+A54rf+onHIT/bIy4kdA87N2D
 k1pb8WZMJlxjbDw0Qyg==
X-Proofpoint-ORIG-GUID: mYENqz5aJhxlpaxARoVarCplN6HdxAPq
X-Proofpoint-GUID: mYENqz5aJhxlpaxARoVarCplN6HdxAPq
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1c153d cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8 a=dZbOZ2KzAAAA:8
 a=TGO0fDnR1mFVfxpfzlIA:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

On Thu, Dec 3, 2026 at 11:09=E2=80=AFAM Cunhao Lu via B4 Relay
<devnull+1579567540.qq.com@kernel.org> wrote:
>
> From: Cunhao Lu <1579567540@qq.com>
>
> genpd_sync_power_on() ignores power-on errors and marks the domain on.
> Genpd can then attempt to power on a child after its parent fails and
> run device start and noirq resume callbacks with the domain off.
>
> Mark each domain on only after power-on succeeds and return the first
> error before either callback runs. On failure, drop the parent
> subdomain references acquired by the attempt and try to power off the
> parents already processed, in reverse order.
>
> Balance suspended_count even on failure so the next suspend waits for
> all devices to stop before powering off a shared domain. The void
> dev_pm_genpd_resume() path logs the domain name and errno.
>
> Fixes: 802d8b49a770 ("PM / Domains: Introduce simplified power on routine=
 for system resume")
> Cc: stable@vger.kernel.org
> Signed-off-by: Cunhao Lu <1579567540@qq.com>

No, I am not sure this is really worth it.

Skipping to call a driver's ->resume_noirq() callback() when the PM
domain didn't get powered on correctly at system resume, sounds like
it is prone to cause other problems.

Kind regards
Uffe

> ---
> I found this issue while testing RK3572 power domain support.
>
> genpd_sync_power_on() discards power-on errors and marks domains as
> on. Device start and noirq resume can then run with the domain off.
>
> This patch returns the power-on error to the PM core before either
> callback runs for the affected device, unwinds parent references and
> balances the suspend count. dev_pm_genpd_resume() logs the error.
>
> Validation:
>
> - Tested in QEMU with injected power-on errors. Before the fix, device
>   start and noirq resume ran after the errors. With the fix, the PM
>   core received the original errors and genpd skipped both callbacks
>   for the affected device. In a two-device test with a power-on failure,
>   the shared domain's suspend count returned to zero after resume. On
>   the next suspend, the domain powered off only after both devices
>   stopped.
>
> - Tested on OK3572-C by injecting NPU parent and child power-on
>   failures and a shift-ready timeout. Genpd returned the original
>   errors and skipped the NPU consumer's noirq resume callback.
> ---
>  drivers/pmdomain/core.c | 56 ++++++++++++++++++++++++++++++++++++++++---=
------
>  1 file changed, 46 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index 4e0a76f1f08f..00211ed76d4a 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -1586,17 +1586,19 @@ static void genpd_sync_power_off(struct generic_p=
m_domain *genpd, bool use_lock,
>   * @use_lock: use the lock.
>   * @depth: nesting count for lockdep.
>   *
> - * This function is only called in "noirq" and "syscore" stages of syste=
m power
> - * transitions. The "noirq" callbacks may be executed asynchronously, th=
us in
> - * these cases the lock must be held.
> + * Noirq callers must hold the domain lock as callbacks may run asynchro=
nously.
> + * Also used in syscore, cpuidle and CPU hotplug paths.
> + *
> + * Return: 0 on success or the power-on error.
>   */
> -static void genpd_sync_power_on(struct generic_pm_domain *genpd, bool us=
e_lock,
> -                               unsigned int depth)
> +static int genpd_sync_power_on(struct generic_pm_domain *genpd,
> +                              bool use_lock, unsigned int depth)
>  {
>         struct gpd_link *link;
> +       int ret;
>
>         if (genpd_status_on_unlocked(genpd))
> -               return;
> +               return 0;
>
>         list_for_each_entry(link, &genpd->child_links, child_node) {
>                 genpd_sd_counter_inc(link->parent);
> @@ -1604,14 +1606,40 @@ static void genpd_sync_power_on(struct generic_pm=
_domain *genpd, bool use_lock,
>                 if (use_lock)
>                         genpd_lock_nested(link->parent, depth + 1);
>
> -               genpd_sync_power_on(link->parent, use_lock, depth + 1);
> +               ret =3D genpd_sync_power_on(link->parent, use_lock, depth=
 + 1);
>
>                 if (use_lock)
>                         genpd_unlock(link->parent);
> +
> +               if (ret) {
> +                       genpd_sd_counter_dec(link->parent);
> +                       goto err;
> +               }
>         }
>
> -       _genpd_power_on(genpd, false);
> +       ret =3D _genpd_power_on(genpd, false);
> +       if (ret)
> +               goto err;
> +
>         genpd->status =3D GENPD_STATE_ON;
> +
> +       return 0;
> +
> + err:
> +       list_for_each_entry_continue_reverse(link,
> +                                            &genpd->child_links,
> +                                            child_node) {
> +               genpd_sd_counter_dec(link->parent);
> +
> +               if (use_lock)
> +                       genpd_lock_nested(link->parent, depth + 1);
> +
> +               genpd_sync_power_off(link->parent, use_lock, depth + 1);
> +               if (use_lock)
> +                       genpd_unlock(link->parent);
> +       }
> +
> +       return ret;
>  }
>
>  /**
> @@ -1737,10 +1765,13 @@ static int genpd_finish_resume(struct device *dev=
,
>                 return resume_noirq(dev);
>
>         genpd_lock(genpd);
> -       genpd_sync_power_on(genpd, true, 0);
> +       ret =3D genpd_sync_power_on(genpd, true, 0);
>         genpd->suspended_count--;
>         genpd_unlock(genpd);
>
> +       if (ret)
> +               return ret;
> +
>         if (genpd->dev_ops.stop && genpd->dev_ops.start &&
>             !pm_runtime_status_suspended(dev)) {
>                 ret =3D genpd_start_dev(genpd, dev);
> @@ -1861,6 +1892,7 @@ static void genpd_switch_state(struct device *dev, =
bool suspend)
>  {
>         struct generic_pm_domain *genpd;
>         bool use_lock;
> +       int ret;
>
>         genpd =3D dev_to_genpd_safe(dev);
>         if (!genpd)
> @@ -1875,7 +1907,11 @@ static void genpd_switch_state(struct device *dev,=
 bool suspend)
>                 genpd->suspended_count++;
>                 genpd_sync_power_off(genpd, use_lock, 0);
>         } else {
> -               genpd_sync_power_on(genpd, use_lock, 0);
> +               ret =3D genpd_sync_power_on(genpd, use_lock, 0);
> +               if (ret)
> +                       pr_err("Failed to resume PM domain %s: %d\n",
> +                              genpd->name, ret);
> +
>                 genpd->suspended_count--;
>         }
>
>
> ---
> base-commit: f38b782ce0702cd07438e982ee42e1f9427d8946
> change-id: 20261203-fix-genpd-resume-power-on-c78e4b4044df
>
> Best regards,
> --
> Cunhao Lu <1579567540@qq.com>
>
>
