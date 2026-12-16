Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419762;
	b=iuiL9eDgikFN2s2XipfgO8H9qsKGdjS6JSMJDqXoFVO16kR6Zg9SJD/c8pOmDkoELuCG
	 ijSCmogTLPNCUsb5deWXs4DvJGHaIpuo9VFZKcy3YFvnvufGd3oMli3C2byx0DFxcgM3W
	 Vwxw7OfJ2TaT4OkvFcDZeBmRErla8HcrjlzkJRUg4PZWp2Gm3SlT6RvCTIcFP1Fo920RL
	 gLX7IyCjcUF6lUQPU8fg4Uq8Em4Gg8Kpyhd1b3TesvYf0Tv3pXR6hVOB6h4tVlwpZvVnM
	 aC6cTeeHMZqjRDLs5wuOg2rTh/QDUbrD3tJ4uL1LX/L9XSiT4mRhUQF/1y+rlOKn3rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419762;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tRyqdCXpFaFsctmAjI9vjp31UrEfwACmjH3H2OYVBOk=;
	b=s9YMh5ZK5agjZf2ai8jqq3/67EkLCAfWKo8XgU/EQ0Am2VZWWygDw1WedMHQ66gWxS6Y
	 2uRB2JLLOsoHChYpgz+4QICHj2JimNJSQc1hNpuU9bYOvpG4nkQ0LjYM+LuJDIgOWY7cG
	 Fd0D6qhjrG01Nx8lL4rwcOmlASjJz7D0lh+qiHM3dK7XOWbAHfAoEmJcxrxQlUqUbJnVY
	 1Gt0PBvxRIxeGlTZeL6il7GstYFeCYVrgTtwE1SglRK3jBoKeD6FcHwU+qnmD7O7M1mq5
	 YCJp+rjOUF5uca8NynXo+FqfRJh9Ci+2Lvqsy3wZkKvWVid/FG25DSSGMaFCkktOw4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ekxjbUDG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gW1Up6Lp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C5E606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36C5E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ekxjbUDG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gW1Up6Lp
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BIGD1559537
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:16:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tRyqdCXpFaFsctmAjI9vjp31UrEfwACmjH3H2OYVBOk=; b=ekxjbUDG10sFMvG+
	s8oexUDe2dEwU3vZaa9/EmZXrD03V8e13/Sqk6nycxRLZWUMzasKIYjM7BRTQPbK
	Dgyv1eBCYHSy2bx/R1kNB8yXfpZxQPEK10C3C/tHxU9I1yffewC2Ns5MDAA0JVPr
	NVsy4TZMas9D5PHg5cQteEnhbeLVLAjMHp+Kd+3tje+jlfIfQ1twt9WzDDd9Qma/
	3mbuba2NBtAgACs6f0lF30VDPaidtEwITJJTOekYAMiGZlXQhUtYAu8+JT9+ZwsD
	R4LCo8vmWH43r6J8R4RDAXeCEjeF60MUFWDjl3NmseNKx2TaimoAXQrq/145eDrM
	hc7RjQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjj74j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:16:00 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-56022179fdcso30998661cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797419760; x=1798024560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tRyqdCXpFaFsctmAjI9vjp31UrEfwACmjH3H2OYVBOk=;
        b=gW1Up6LpZtCOnjle25yMHz6chhORBexGWxBb0RBaK2/7kmmno1R2E29xbfX6dKjnHI
         4w+KSIET0lAPWf+L8ez73j9mKGBhaYGAZ2r4y+VCDdcNq+CCOOmQqVFa8Vstm9DhAsqn
         MixVeEcvgF6d6QWDp40oq/VP573V8Zo1vS83qBiPiClq5wqLMvzImV0cEMQ8IyrE2W4d
         ERSQWuVwsuJcoRcYDLV+GLsnLEXJpk7iNNCqHDUP9IpTPApJnDQB91YJ9T80oeX7UPLU
         IESpLVhsas5dgPjzgyMQa4ViPYqivZayfbsTMEKv1OHRT47cvlLLs8aDVLzdw5Iqnsjg
         2JBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419760; x=1798024560;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tRyqdCXpFaFsctmAjI9vjp31UrEfwACmjH3H2OYVBOk=;
        b=WiifDti3R/Q6DvFyQoqKkB4z2jxfHfLrNC2mOIV5gu3CEq8JMZDDlmro4rc0osyGcz
         3BIXpPG2smCN5sEqBXDQZ2dXSUNBgkv8ORe3BYv7qWAdES+LI6EnA/7vod/EAqT+VjMz
         Jhq4jGePRnG0ZvK3u2PxYbCFonDqgEoQHPIyx6Qn53lzgQQn3pbaP7rBPXc1BdpPINZC
         8rNwcq9ixDPtk88t+SUnmFhFcPIC1dLq5UPGqIDsag4SRPo880sXJ82Vsr+hWVG8hvBv
         9LBGOByNJo017HE6uxVrWnTqeP9ihNSPLv604d9Lhte8lcFtS2A/Q3vNp/dn+KK7Fs0f
         L1OQ==
X-Forwarded-Encrypted: i=1; AL+hErGrIBnoIYKLxZxKh+1yaM38yuLjrVpofsTNpKAv8Q/m8Oqdmj0WMehzDGS7Z/h9U0I0tatY1P51Bz14U6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPQtVIxGsAxU5vhMN3E2bDD99AfCkLCNs0InI0jOq7uxqPGNJF
	+KXaxf+1lHtU1bXZFRfvP8hv/I5dviOLkZtpQ8lWlSQP1bnz0gDEDaO7L+ZpB5BWYZMDg+fdKlf
	M87MLiKSKU0/2Fcl2jSEzmrdNWI4KTC+X+2hH1oIXneBMa784diq+hWBGN8uClbDfIME=
X-Gm-Gg: AZFdTZepwOgnsZruftA7Zg3dS3vIhn7EjuhqXho2DqtktT9Z6P+IdGGTtqbjoE52NwW
	v9yDlFCD7HrUfT/oXq59ZSbLMdbShs8Y7KVFVVH1Bl79ez1Z8CR7i8IgSu6KM2MbVSEckuF7cPC
	QTyUbgbtZCVhrcSFsIfz9tvD57/Itl+itp5JcQApl/4ZIcU2BBZSLllhLclMiXi4GTg2syDMYbf
	gnV5B2Kal+eh5cqbMvjgyQiaOS3oWu9d3t2xiXsx1UUCQBdlAKRk+LpIUZ0r/DEwpKTFfLmx3SJ
	F5I3Jc+VgeYJCRQNWfm4i+lygcAT7t7Ni7YYbAprzlN7vVeZaIc9oDes6/sR4+AO/odhSzmAGM7
	rN9bNDYjusgelEp23sgZYXBiOo/Yt+QQBd/l7qag5HcQEdJJTbTbbEcuqIB2mdZrNv9gyP2orME
	Je4taR1EQHGb9j+Q==
X-Received: by 2002:ac8:5d55:0:b0:560:2430:f981 with SMTP id d75a77b69052e-5603dd3a24amr39539091cf.52.1797419759549;
        Wed, 16 Dec 2026 03:15:59 -0800 (PST)
X-Received: by 2002:ac8:5d55:0:b0:560:2430:f981 with SMTP id d75a77b69052e-5603dd3a24amr39538751cf.52.1797419758976;
        Wed, 16 Dec 2026 03:15:58 -0800 (PST)
Received: from [192.168.0.31] ([212.5.153.243])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ecesm69789266b.78.2026.12.16.03.15.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:15:58 -0800 (PST)
Message-ID: <159fcd5c-df8f-469e-97f1-be8abaf26a3e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:15:55 +0200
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
Subject: Re: [RFC PATCH 0/2] mm/damon: migrate pages to a specific zone within
 a node
To: SJ Park <sj@kernel.org>
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, linux-mm@kvack.org,
        david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com, peterx@redhat.com,
        liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
        mhocko@suse.com, tatashin@kernel.org, pratyush@kernel.org,
        linmiaohe@huawei.com, nao.horiguchi@gmail.com, osalvador@suse.de,
        gourry@gourry.net, ziy@nvidia.com, joshua.hahnjy@gmail.com,
        rakie.kim@sk.com, ying.huang@linux.alibaba.com,
        matthew.brost@intel.com, byungchul@sk.com, apopple@nvidia.com,
        hannes@cmpxchg.org, surenb@google.com, brendan.jackman@linux.dev,
        harry@kernel.org, kasong@tencent.com, baohua@kernel.org,
        qi.zheng@linux.dev, shakeel.butt@linux.dev, axelrasmussen@google.com,
        yuanchu@google.com, weixugc@google.com, baoquan.he@linux.dev,
        baolin.wang@linux.alibaba.com, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
        sudaraja@quicinc.com, sukadev@quicinc.com, pdaly@quicinc.com,
        obabatun@quicinc.com, djakov@kernel.org
References: <20261215151851.84985-1-sj@kernel.org>
Content-Language: en-US
From: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
In-Reply-To: <20261215151851.84985-1-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: UtkMyTcGogK0aD9XmBZxo7AC1wQUL2Dw
X-Proofpoint-ORIG-GUID: UtkMyTcGogK0aD9XmBZxo7AC1wQUL2Dw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfXyQf4QaLkrEA4
 S5Rs40QsxGsrp+alojIHkNG5wyUbpsfujc66d1rd+8vR8hg2V0S+O3aRUhlw1D5SHTfDSfjcpW6
 QOEEQPEvGDIavv+/sXRDYDL9ESQ6JsQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NCBTYWx0ZWRfX3LhF8vAAoteD
 PU05jg0foHCKdI/Vn0+FC6/k5LbmXNREcKeY2drSj040AqpC6fm+ymGzhLw51MSYb7xzUOXaqZ5
 BjXAjarBM2i1vvm1yFP3bDKoQRENqSWss1bvspnUUDreQT5e3wH+5hu+W1LXIsZ5c6+IqmWxB8y
 q6LOoMQRdaV7AuNnIVmxX2zFNCrLNxDjZ8YT9Jd5IitaxBNZVzxkXuSlIt7iHqkAwb8IWyk0DvC
 5+xmB+UTLSF5e8/EVuoTNMUYgkn5saPEMyXpoUVM7FC+Zxr7o0OXp/IpmU9+sj5shsmKgIbj3Ls
 +lp7yWNHfsT9NqnSQu15+gqw+QrN/rILmjUZdMfBOuIzXefbzKaEPvzBOB7hhsRVpqOpx2rjydn
 O8z0IFLIcj0wBvsRGTxmS16DSJz9QtWuiOJIuQkP4ai6YeTapfoVm5UJEYz2098w2iYqmmpH+J7
 CcOsjaZQTU9QbOaOyQg==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b2272f0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=douLNevBrtimd63D7eljNA==:17
 a=583ra03oyRkfm8qM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=lAoUk9JokLukCJM4c90A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160044

Hello SJ,

On 12/15/2026 5:18 PM, SJ Park wrote:
> Hello Georgi,
> 
> On Tue, 15 Dec 2026 03:37:55 -0800 Georgi Djakov <georgi.djakov@oss.qualcomm.com> wrote:
> 
>> This series lets a DAMOS migrate_{hot,cold} scheme move pages into a
>> specific zone of a node, so that occupancy can be rebalanced between
>> sibling zones of the same node under a user-defined policy.
>>
>>
>> Motivation
>>
>> On single-memory-node systems that use ZONE_MOVABLE for power management
>> (e.g. phones and other embedded devices that offline and online memory
>> blocks to save power), a hotremove+hotadd cycle leaves the zones of the
>> node badly balanced. Offlining migrates the movable pages down into
>> ZONE_NORMAL; when the block is later onlined again as ZONE_MOVABLE, the
>> movable zone comes back almost empty while ZONE_NORMAL stays full of the
>> displaced anonymous pages. Allocation requests that must come from
>> ZONE_NORMAL then run into reclaim even though there is plenty of free
>> memory one zone over.
> 
> Thank you for sharing this interesting motivation.
> 
>>
>> Nothing corrects this automatically - the page allocator fills zones in a
>> fixed order and kcompactd only compacts within a zone, never across zones.
>>
>> This RFC adds a generic "migrate into zone X" capability driven by DAMON
>> policy. It does reuse the generic DAMON/DAMOS machinery and adds a new
>> capability as the existing node-to-node mechanism cannot express an
>> intra-node zone target (e.g move page from ZONE_NORMAL to ZONE_MOVABLE
>> of the same node).
> 
> I will let MIGRATION developers to comment about the migration side change.
> 
> DAMON side change looks good and reasonable to me.

Thank you for looking into this!

> 
> [...]
>> TODO:
> 
> It would be nice and helpful if you could share measurements of the benefits
> that you can get from this change.

Sure, i can do it.

> 
>> - Document target_zone (ABI + admin-guide), add sysfs selftest
> 
> Thank you for calling these out.  I wouldn't mark these as strict blockers.  It
> is fine to document ad add tests later, in my opinion.  Especially selftest
> could be added later.
> 
>> - The vaddr path not wired yet — only paddr migrate supports target_zone;
>>   vaddr weighted multi-dest path stays node-only
> 
> It is ok to have some DAMON features that not supported on specific operation
> set.  We don't ask all operation sets to support all the features.
> 
> Hence, if you have no plan to use this feature with vaddr, I wouldn't mind
> keeping it unsupported on vaddr.

Thanks for responding to all my questions!

BR,
Georgi
