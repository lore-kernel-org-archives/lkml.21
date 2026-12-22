Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922008;
	b=S4YZD9mFoCn1O+pX57ou5INcT4Q07KkqrVlu+sTI69NZBij4ScizvbXRPTHPCqGKYyuJ
	 A/P2efrjE4OMmwFR1tBkmkmKqHF+U5SdQ/muQSiZ5HqzdOfhVU2J6lkUrfB/5nUCgiToy
	 a+CXHdb0+r4UVLgA6rZEL27FuItt2Cb/wVIlzinu2sdOWjIaBJWUs6gU8iUl/lEp4tvM0
	 1KITfYRHqkbEmMkOLNVnpua4bJANk9sRuf45iWpsS1/43uawsHLWXOvq1cnAPOqCz6uIq
	 WnZNhQ4ksQ24wmbbn31mbu3BdESY/zGvRT9sPXd0B+7rAh4S9MYEvegkjuAfwqCaT1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922008;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oezvs69KpPzmifwoIidRQGE8hy7i0ZoYS9OObo7FBgI=;
	b=Z9zK9k/45KgxEa06ukLYs16rdYayQqPC4v9r03v9CyNtj4uFc45AjRfY714DLuWGmUaL
	 Am7Ng2vIICze8n/7LNVJgmVSjiMuypNgcduz0p9ZnzKgsgUEMqYZ6r/JHGloMc32JPpES
	 ddLpMjgCR8xr0Qn0TKHhobPASO2tcvZzdw3SyKqBlUpcgDskAF6rv90eCt9rfGNLHKptt
	 PQpNCQ+KXiIJDHzW4gZOB7hJ+iJsh3DItnwFJM9wmjRPUL8bNYt1Cr+FrgnDI9AJKdLjT
	 1g94Az/4LKhwyT+ssl1HwhDb2argDaHCunK/bkl6DlWnjAOOyFiR7ITkYP+9FdOy6ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kD610viV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PK2XHjAD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF98606A33E
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EF98606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kD610viV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PK2XHjAD
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VHQH1682186
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:46:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oezvs69KpPzmifwoIidRQGE8hy7i0ZoYS9OObo7FBgI=; b=kD610viVg7/gcSBy
	C44IJpzlD/bUn/1L63tdaLLNpDuwNeMwUzaUd9Agt/JS/5gVvNXT8lG1GF4EBu0j
	yo17VnVC/bWRD1mNY6vs+yFupraqU5Kku8wN3Bwby7S3B5ba58IkJd3t5WTIPhoK
	IBZlQFwWN3Fgr9Z0tYq6QqXLJB20CGmf8qB5zCrz6OaYu/qR2jRoJ6G5+UGZ7ipa
	eTURo8uzCQN54Fm9Dhy46RGfX8vj9u5e9daFwWYlu6jEZqq7Obndm9DuqivzCwpw
	L1p0e9B5nG9H+gXd94MWCNqOXy8+TqS7jsdX2PswLHq39EQN0EcX+DVWcVUAmAPx
	lqnU9A==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wykqr0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:46:46 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f250cd2241so327424b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922006; x=1798526806; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oezvs69KpPzmifwoIidRQGE8hy7i0ZoYS9OObo7FBgI=;
        b=PK2XHjADVEJuCGPiQPDYY5Vzy6aBg833PQvDJjQ6wLCDo02oGgES9ZlkcdZ0llQXEB
         76ZQKDhAmtdt2cblwu6TIEWzx7DQzMZyvd+oGhwpZcgbZKYIa+2/QB8Ayz7SI4JKrPO8
         RyixbLg5vtR8nHXXsDRq++XPwhg0ptPOz5mDQxcsInfth6sLAxvuqKYE185quZPcHbVF
         uK8oQZpzwBtzO3qZWaBlBC8MHuKkN8fteRNp8UnLcSJxTpgdWuyW+I+M2LcoNvt2JNGh
         ctb1ybf9HK/uKwRxVRAxJ5COKbbFv+ULsGzAsvrsi+kZbEgMhM7c+KQ8isYQVLQN51fG
         R29w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922006; x=1798526806;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oezvs69KpPzmifwoIidRQGE8hy7i0ZoYS9OObo7FBgI=;
        b=OisHw9KJMXATYkCtQ3khiqErbaTtaHr1aK3WL9Y3+UjolvLybe/14Vhw5QnoiZK15A
         8HOwdx1B5rrvU3por3QuibxUrzN1SeVriPCmTKKTERDj9eJD8jcBeVv/4aZwDli/cQYJ
         R07qgn3GCm3zUDXLeC2OSg2uVca5taDZjermKO3z//2+YYlO1zQoawCZdQNYRFXsGtfR
         BN2kCOB40rAZ3boWBXWbP9MuX98AtgQuOxAXe/+BCNQUfh3tU6hK3pbHdYMmigNNCRTZ
         R2M3DiAIj49AjL0loGkczX6NpNBB3JtZflQUSCtlmahyiEkZCnHICPHzg+yUDBcjha5s
         fPuw==
X-Forwarded-Encrypted: i=1; AL+hErGzt5hjY4NiXO1IxIPleWVpF6fyqXwZSjGSlkzysWPFSCXpRYBrFpXO++aRFViUNEYLM8FDIwC+d2D0wpg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgi84kWq3G9GhnGCODUh2CY8W22neln7ytg1+21CkuQwz1VZVY
	kR5K/nNtnGrHQZepF48owa3hd5dXXwb0p1cdpV3O8vzsfhqZ4SUhrfz1CNYC+s/Nv0+lKuB/n/2
	fVCUSG/dg5ulZ2JYzokBc70b5anDftGdQr/kzQg1KRlQaF+A2TMcUJUpr5BiCYGfmJy4=
X-Gm-Gg: AZFdTZeWsalDp6IG48WGv8pjTfhr+Vi+g/TMUlIYdzHqwkeDMsQQ8NLkv2Zz5J1i9li
	VYidpGWa6UIJ8oitmwcQ5LQ0jz3XnZB6XUhNLUfC0N81rCa7/KkTN0WQOE21kKXVvSnnkd/hYkc
	z0OKgu8o750C2/c7F5DeqM2Rp0T8RAQpgQjndCUwsTM/9tuyo4/jBefm/N23V5la5V7fOEVRbPB
	WP9tnJ6tGL06PVYVfOiiTyVufZo1MwErmLPpRWF+dYr6qNh8Q6o1p1K2QikgKysHzW0vf6pgkoj
	m+JGG2QPXzaCHgSgiXqgKcjAvYX7mGvOwNx3bYJVTcfff9QoJuvzE2Qwk3NT7Ie/VMuxEMf9Mly
	i+QvDStfd8CneqzWOmafGBCirtW1wONxwnULbR4DdvGOCqfAcbOob6xR5W2UM2RcsurXRNm2rk4
	t+KAgh+nP/YAFSBQ==
X-Received: by 2002:a17:90b:3811:b0:3bb:72b1:2444 with SMTP id 98e67ed59e1d1-3bbbbbce227mr907893a91.62.1797922005815;
        Mon, 21 Dec 2026 22:46:45 -0800 (PST)
X-Received: by 2002:a17:90b:3811:b0:3bb:72b1:2444 with SMTP id 98e67ed59e1d1-3bbbbbce227mr907884a91.62.1797922005337;
        Mon, 21 Dec 2026 22:46:45 -0800 (PST)
Received: from [192.168.0.6] ([183.82.184.176])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm5753469a91.0.2026.12.21.22.46.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 22:46:44 -0800 (PST)
Message-ID: <c2edaa0f-543b-4d45-af4d-051f5c6d2e2a@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:16:38 +0530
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
Subject: Re: [PATCH 1/4] media: iris: Tear the core down when the firmware
 does not become ready
To: Bryan O'Donoghue <bod@nxsw.ie>, Bryan O'Donoghue <bod@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-1-c932ddcee73a@oss.qualcomm.com>
 <496fadab-9751-4134-bfcc-d5ca1fcff655@linaro.org>
 <cbb2db67-457d-4c38-b200-b45c810d79f0@nxsw.ie>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <cbb2db67-457d-4c38-b200-b45c810d79f0@nxsw.ie>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX5aC1m7xUkosk
 1gpexqW468+W4nlBXpWm04NNiOB5OHzjghRsp7b+GwxIyfDvA+YrIgbEfpUvXFbIyKJyZegt1eG
 Ncmipe/qbtTEn1o9j4HdkaI5Q9h4dwo=
X-Proofpoint-GUID: Kl_FcyOmfwR-ntgdEuphtB0BZOi38xxc
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b2a1cd6 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=XMoqhDnEokvW6Sy6JsM86g==:17
 a=XJtRj4mt7WzImJDa:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EOM3JW6gwmp4ylKL19MA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX0jsfKwQncCuC
 B0MT/muUpeyO/TVrbo5S/fNhPq/NeoATK8PPOewh0hFnldYOc96ZJlMYV2kFQaxoriTRo/K38Zk
 eeAkgrpq57GRBNGdfp+5UFEZ6+bs5kmETq1f4S/b1gxcSg3Cu0QzBLRfJvzfbEqARvLAVJ3zyKz
 KlN78eRNBs1kkdeu5izzikasn7+R30LLLvB2DpoudrLT/siVjEZ1ChVU9ubkK2Jmnnh4ClXivhF
 E70TNJbyhy8FNsOF2cnRX3hvXKJ91e8JjsQDGskXa6/R6UB6kP1AQt7IvS2RqD4fGw6ff525O5Y
 aeUVyT4hRO/6LAGaqeBFFY4ClFb0uaHAFv8CcRdBKiXsFIiMEQ161GHyG6m0ncyVLFTpXxVlEuv
 eELfXtNSJIcys/RBXS0brr7QlWVis+CRoEYdBW/8B6HJjk5uH3Cakpsjkw5RXP+ZPii68i34eNF
 /X58Icj8k/5L9Ec0gxQ==
X-Proofpoint-ORIG-GUID: Kl_FcyOmfwR-ntgdEuphtB0BZOi38xxc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017

On 12/11/2026 5:56 AM, Bryan O'Donoghue wrote:
> On 11/12/2026 00:18, Bryan O'Donoghue wrote:
>> On 11/12/2026 00:13, Bryan O'Donoghue wrote:
>>> BTW it looks extremely dodgy to unlock the mutex resume and get lock the
>>> mutex and then deinit.
>>
>> Ah I mean this has to be wrong
>>
>> {
>>          int ret;
>>
>>          ret = pm_runtime_resume_and_get(core->dev);
>>
>>          mutex_lock(&core->lock);
>>          if (core->state != IRIS_CORE_DEINIT) {
>>                  iris_fw_unload(core);
>>
>>                  if (!ret)
>>                          iris_vpu_power_off(core);
>>
>>                  iris_hfi_queues_deinit(core);
>>                  core->state = IRIS_CORE_DEINIT;
>>          }
>>          mutex_unlock(&core->lock);
>>
>>          if (!ret)
>>                  pm_runtime_put_sync(core->dev);
>> }
>>
>> static int iris_wait_for_system_response(struct iris_core *core)
>> {
>>          int ret;
>>
>>          if (core->state == IRIS_CORE_ERROR)
>>                  return -EIO;
>>
>>          ret = wait_for_completion_timeout(&core->core_init_done,
>>
>> msecs_to_jiffies(HW_RESPONSE_TIMEOUT_VALUE));
>>          if (!ret) {
>>                  core->state = IRIS_CORE_ERROR;
>>                  return -ETIMEDOUT;
>>          }
>>
>>          return 0;
>> }
>>
>> struct iris_core {
>>          enum iris_core_state                    state;
>> <snip>
>>          struct mutex                            lock; /* lock for core 
>> related operations */
>> };
>>
>> So... is core->state, the literal state variable for the whole core 
>> protected by this mutex or not ?
>>
>> This code looks pretty racy to me right now.
>>
>> ---
>> bod
> 
> There should be _one_ state transition function whose job it is in life 
> is to own the state transition and it should _require_ holding the lock.
> 
> I realising I'm ranting but nonetheless we have
> 
> - mutex_unlock(&core->mutex);
> - wait_for_system_response()
>    modifies the state for the system, no locking
> - deinit();
>    Takes the lock again, modifies the state
> 
> ?
> 
> I realise its not specifically the bug you're fixing but it highlights 
> some pretty broken locking here, your patch highlights it.
> 
> ---
> bod

Yes, iris_core_deinit() unloads firmware, powers the VPU off and frees
the queues. That is intent, so next open starts clean. I will reword
commit message to say it in v2.

The unlock before wait is needed, as firmware response is handled in IRQ
thread which takes core->lock. The resume before lock in deinit is
needed too, as runtime PM callbacks take core->lock. That order is
already in iris_core_deinit(), this patch only calls it from one more place.

Good point on core->lock and core->state, a proper look of what they
protect would help. Vishnu's unbind and IRQ series are already touching
them, so it may be best to do that as separate series once those are in.

---
Gourav

