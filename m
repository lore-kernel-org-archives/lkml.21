Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068761;
	b=B0hoWTDeIo8LHVamD0aTJafZom6lnhSh3iZMFcmDOXYCukAh4fFbbKKe8ZdWkG4DCFr/
	 GuQ7YyEFjZRRSlfF52hRwGBCfH/Dh4/ieoUsBP0sSg84E6jznUJkA7/uhUzX1unTNumnK
	 rrMUrxdjzuY6Z/jGbDhLnW0A0Tpry6+g1zHB0eL01Aywu/104TntO9+xv4Ksg8aAgz/4D
	 7FhfeaIhqZCQAEExYNdAkZ5PnhzK/kY0vlzbBGUquQNHdKnVhJ++Ud9oeCO9mMKeyl+Mi
	 QSYSkb4GSwFMeZ/kUwnc30aldtiga0ddXszr7+vhVPvOXqSTsmGdiSffIZlkFKd/kvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068761;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=p++tBJrIJlILgbvlwvoeoW/2FvaFxt8v8eTNpB1Uu+o=;
	b=aY6NTm8kxXMYCDY1/2cORS3ao4YCpsPIW7WgBd4wkDE1/4ataVVffGvAN1wZvTE847qv
	 MTGnWdNJsdqhM0aXGmXfs8VkDPcDDc2yiPEKZLxy1rWu9avTIgb2QM695bAC6OadMxqD5
	 bG8dZiNm9W43eORT/Iu6s2PFwrT3mvP6qmOb2BwJtjHoavsYxmQZ0bTPir7d82QfgJNU6
	 o0mY6Ff+1JJ9CSYo5STDAtRWVxd+ym18LFbA2Lg+J3uPE7eKLzL7rvl37fj5gpbJtlnPy
	 JGFmHGmqFXuxYiVmyo7pWc1R1uVPOHmWLOINYM9WWAIgdg5FccBcEF2Jzxmnr+MU+bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oldschoolsolutions.biz;
	spf=pass smtp.mailfrom=oldschoolsolutions.biz;
	dkim=pass header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=0lSqLuan;
	arc=none smtp.remote-ip=212.227.126.130
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE542606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:59:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE542606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=0lSqLuan
DKIM2-Signature:  i=1; m=1; t=1796068758;
 mf=PGplbnMuZ2xhdGhlQG9sZHNjaG9vbHNvbHV0aW9ucy5iaXo+;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=oldschoolsolutions.biz;
 s=s1-ionos:rsa-sha256:WflO0k/lS9bAlvME1JHhE6d8RTvZ
   bRAELtBi1qnlVSQ6cpTuzdEZ30uyaw8o/PorxG7PsBWbktWy8BlWno3YLRxwGgHyOQT4vDulYWW
   b9sJZGmOEJYMcAnmRMRGma9qfTuIWhVacruXTAbJovxsOeDRYbKO82SJf5DOrBKazXmXCqKfoWr
   F+MgAczKdavANPP6Rct/wNGy2CPmGrlj9W4MxjHaAYYlTSva1Eq54FmgPiGt2zjQWsUEvOEfkjc
   8Jk4O0ktJv+sPGF+J7ed9UTu9DEd8SYf/PgHsq9DpNHJU60oVBlY5OkjsHnDVVU18sHTzspxJss
   6frqjAJ72nyJkQ==;
Message-Instance:  m=1;
 h=sha256:
   5LOVrm8x3qjaMtxLWDh+abUwQ77dYftwDOezy7SIUlE=:
   p++tBJrIJlILgbvlwvoeoW/2FvaFxt8v8eTNpB1Uu+o=,
  sha512:
   cbi2oE+u9vN9Q+yFJw4V4fX7EjuCoY2IUZlsz49yjCdR8Gsm7QW2xAiFpKGVWv3RDhKQhgjEv8jQqYc7o3gA8Q==:
   kTz2BPcDfDjN089Lhqq7iiiqtPs9EmjBz2cS2QrbLPgEjR+wbgNSZdubOOxnnkt+cjmqSorQSbVM88vIgpK/sg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=oldschoolsolutions.biz; s=s1-ionos; t=1796068699; x=1796673499;
	i=jens.glathe@oldschoolsolutions.biz;
	bh=p++tBJrIJlILgbvlwvoeoW/2FvaFxt8v8eTNpB1Uu+o=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=0lSqLuanQm+MiLK5rLnI+tzArGA37/INaZHnjO3OmCNQBJG4a9vqPZRKz1d4go1s
	 /cJI/W9EsUINPpzFZO9X4RDSZW8DnxzdBx3KZMyT5I+wT27F4MtSUHLb6bGC7gs8i
	 Xv7SFzrEZC7C9ofClt5OsO8rn1liSFpt/cL5qUj95M/CS8kHUWKi+g6stH50wWcnq
	 3Q7adHruwrd9P6603SQIGAkVIxzklfUBxfPQyFFR4Nfrbci0S1FusgpSEahuLT06b
	 D2iPgYzr5vaRsMhWOE4g75zgSQ3LEvNi/O2HMVEeFd3RADSZR6nKvtg+P8y8MVdn5
	 8r+mmh4y2m6W2dsGAg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue009
 [212.227.15.167]) with ESMTPSA (Nemesis) id 1MxUfh-1yQcs62Z1V-010eWQ; Mon, 30
 Nov 2026 20:58:19 +0100
Message-ID: <aeb5f602-c395-4edb-82b4-97651ae196eb@oldschoolsolutions.biz>
Date: Mon, 30 Nov 2026 20:58:18 +0100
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
Subject: Re: [PATCH RFC] arm64: dts: qcom: hamoa: Drop cluster_cl5 idle state
 from CPU clusters
To: Marc Zyngier <maz@kernel.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Steev Klimaszewski <threeway@gmail.com>, Icecream95 <ixn@disroot.org>
References: <20260604-dc_zva_mitigation-v1-1-d1148c1c0259@oldschoolsolutions.biz>
 <87bjdp9znw.wl-maz@kernel.org>
 <2fff4ddf-ea2e-48da-8a7e-e58075597b00@oss.qualcomm.com>
 <86qzmhteb0.wl-maz@kernel.org>
Content-Language: en-US
From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
In-Reply-To: <86qzmhteb0.wl-maz@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:pG894kSbwRSUrNzi0/viSty948IPg5rgsUHWGEgrMfmoBY05Kb8
 qPQfXis6+xUBjwUjxUCEGeC1PUsSXUGasARLpRGYVmchC0P0Jp5b5Wcm349pRZ2s5N//zgK
 OoubIQNjLKZJxqbbdx5UzFxqkvBx95kBCqEm81lPctHho+ftow3h/LpZsCSPytLaJmbHav1
 pzUQVrQXH6gqzG48e2OdQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:JLiU3hAjgTc=;HjBf8nfq52wmsEmHEXGrY0rKmoI
 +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

Hi Marc, Konrad,

a late follow-up with some data on what to do with cluster_cl5.

On 6/8/26 14:19, Marc Zyngier wrote:
 > On Mon, 08 Jun 2026 12:40:02 +0100,
 > Konrad Dybcio <konrad.dybcio@oss.qualcomm.com> wrote:
 >> On 6/5/26 10:09 AM, Marc Zyngier wrote:
 >>> It may be worth adding a comment somewhere in the DTS file, as
 >>> cluster_cl5 is not referenced anymore.
 >>>
 >>> Ideally we'd simply mark cluster-sleep-1 with 'status =3D "disabled"'=
,
 >>> but I'm not sure Linux (and other OSs that consume this) actively
 >>> parse this property.

Rather than disabling it, I tried keeping CL5 for system suspend only,
using the "system-state" domain idle state property from Maulik's
series [1]. genpd skips such states in runtime idle, and only the
s2idle path can select them. The clusters list CL4 and CL5 again, with
CL5 marked system-state. For now this lives in board overlays in my
tree, hamoa.dtsi/purwa.dtsi still have CL4 only.

Test: icecream95's x1e-crash [2] running single-threaded, first
without suspending (CL5 usage on the cluster domains must not move),
then 20 manually woken s2idle cycles, with the genpd idle_states
counters read before and after.

- ThinkPad T14s G6 (X1E-78-100), EL2, CL5 + DRIPS (system-state):
 =C2=A0 no reset. No CL5 entry in the runtime phase. Over the 20 suspends,
 =C2=A0 CL5 usage and s2idle went 2 -> 22 on cluster0/1/2 and DRIPS 2 -> 2=
2
 =C2=A0 on the system domain.

- IdeaPad Slim 5x (X1P-42-100), EL1: no reset. CL5 entered in 20/20
 =C2=A0 suspends on both clusters, DRIPS 20/20. Overnight s2idle 1.253 W a=
t
 =C2=A0 99% cxsd/ddr residency, against 1.269 W with CL4 only and otherwis=
e
 =C2=A0 the same setup.

So CL5 in s2idle has been stable on these two so far, at EL1 and EL2,
for a small power gain. I haven't measured anything that tells why CL5
at runtime is the problem, only that keeping it out of runtime idle is
enough here. (The T14s EL2 setup doesn't reach cxsd collapse yet for
unrelated reasons, my guess is the ADSP, so no meaningful power number
there.) The devkit with its PC-mode firmware isn't covered by any of
this.

If that direction is acceptable, I'd do a v2 that keeps cluster_cl5
referenced and marks it system-state (with a comment), instead of
dropping it, once [1] has landed. Until then the RFC as is, plus the
comment you asked for.

[1]=20
https://lore.kernel.org/r/20261113-s2idle_state-v2-0-ad604182e7e7@oss.qual=
comm.com
[2] https://github.com/icecream95/x1e-crash

with best regards

Jens


