Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468512;
	b=NSppOVfZI93jce83x7ht2wq1kW4LhftKJkKAoAmzqVI1dmmGq7d1/Y3y5WZQKq+/Tpf7
	 Cqw1JVeY+wNkFepa1lLK6R2PAkSX0rqnTYB/FcsLe+NVXI2FzAYBzVzXxG3a5vTRyq0Ue
	 Arm5Tm+i3PJfRCWjL+Vs0qIDr8ivl3x4v0baB0r5Y53G5FqfFtpVzPmwzCcWLoQ0LhzyG
	 rvVBMCPjus33ltXa8nBSzs4cUkEsZYahS9K6wPgKylRwlK2GpkPI3CEUFm976ff6L33uj
	 TsBACm1cbMjV+r23UmgbOMujzHwGBhkI66mOzyRvYaXlhC9FcnMszmaolkpvXuV7VAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=NprCms4chX0YJf2d/5HVSyF/FfYxJMqoBC1+L70Yx3Q=;
	b=Ixyk5EqbQvEMMQ0qUP+qXHu0DnB1frZWheOyRwwSk4eITOVEDhlqpbJbVUb4vHaWT1GQ
	 y5p+qoun47ZZaaFtiHWXrxiAI8e7GKW6bejaxOhzpQZCMofc6zx2kzqQDnPuCcfxSvWW3
	 M1BPzgBPN/hx+ulDJoBIrdHQrrUE+OX53q4YD+FKUBOJW/lHjQCMoAOp9pfsYlaSsCVSG
	 pO3fXgZ7Ks7nsbe29MbX8X5LD5DSoAOjvM5mx1G4m2n16r+rBiNDWqVJxV3H4YhK99gg2
	 3wSJbXCFGDb+Z/s2n/wqDA5caN2u7O0JCUN+qFCtZnw7+XhEAtb4secaRSMqLN1XKGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CIQjVGpK;
	arc=none smtp.remote-ip=209.85.160.197
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574DF606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 574DF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CIQjVGpK
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55f25154c37so4676491cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797468511; x=1798073311; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NprCms4chX0YJf2d/5HVSyF/FfYxJMqoBC1+L70Yx3Q=;
        b=CIQjVGpKLcjz5DrIVGFIfHE9kYP3u38WaWVILajlex3xQriVnjdoUCiNOmClfK+pL7
         eDdOPJv4VQEr2oXLIPRYXXQuVmWyyTNOEdX5fjIXVgqN1OtheQvSgeUNT0tZEu69pNhQ
         6knlgx/Pq3gq3GtaAVz4mZ98xX37dlRV4/REPhyvD85nIusl7HJ+WUroq8353/4r+gVa
         /5ivNEprvdM4skKadUq/qDCWTFEr1BWkyu7Nxtkg37VCwiA3SsZjy7SyFV/CKpDgD0W+
         nzZRGZi4iMfzBEyVq2gbhlyikrapWyAPCnOMDc5zYKu2CYLhz0bax6CHOcTXekxFUVfU
         ZjiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797468511; x=1798073311;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NprCms4chX0YJf2d/5HVSyF/FfYxJMqoBC1+L70Yx3Q=;
        b=EJL5iyUA6K/UvIZC87vUNWFQOCCHNWDX6Rj15uIVtUdkf65Kh0uJHbQEjOJ2rSqeTX
         z+D2pya0brCNIoQV6Z1GB0r5PnQUtc5KXxCL45XD1xOcwxFq3jv8KV3FMJHZOO/QOvoe
         vNLpu4tsuOGyw2X9tiiasjy9FEX7cJVu7wDtRPrsXdUplc7LZp/4WTyS+U8RTzQQ02ii
         EuRhuCjqlqtImpA42F59ymC6Dqmz7gNI0QqOG5zhhJtNdq0UjVuZLZPC9i4BuF+N7e5e
         2Ykpf8ynMkoNPEtyu4AZFgoFfRQLNp/rg3tPO+/GF8MQPRPdcFQoG2YTHOG64ZlI2nhO
         x2tw==
X-Forwarded-Encrypted: i=1; AL+hErHbJO8QOSvc8mc9BKYU0GZR9sE1Xmqbic9zwwH5cjAi8MOMWb+sjmDKQEnt1gE374TjpsD0hA15PvPIFmU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE23i9kjmsavZ+ONmn9KfKxvD97LkNxj67aLnZ+wAK9XlEgciVd
	n0s0SgEWi325fhv3B6bWm/2GKiuicbGCKGsPanj5gCW4Qlc1PZED+Q49Kx0YQ6vMUgmdH9CoV9w
	MKkOdArtI6A==
X-Received: from qvcu15.prod.google.com ([2002:a05:6214:1c0f:b0:91e:a381:33f5])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:7a8c:b0:533:2c5b:d668
 with SMTP id d75a77b69052e-5603fe272f6mr55130091cf.30.1797468511024; Wed, 16
 Dec 2026 16:48:31 -0800 (PST)
Date: Wed, 16 Dec 2026 19:48:30 -0500
In-Reply-To: <20261209172046.715934-1-sdf.kernel@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209172046.715934-1-sdf.kernel@gmail.com>
Message-ID: <willemb.1e0237b31d9e9@google.com>
Subject: Re: [PATCH net-next v3 0/4] selftests: replace iperf with kperf and
 add RR
From: Willem de Bruijn <willemb@google.com>
To: Stanislav Fomichev <sdf.kernel@gmail.com>, netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org, 
	pabeni@redhat.com, andrew+netdev@lunn.ch, edumazet@kernel.org, 
	shuah@kernel.org, bjorn@kernel.org, sdf@fomichev.me, 
	maciej.fijalkowski@intel.com, willemb@google.com, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Stanislav Fomichev wrote:
> From: Stanislav Fomichev <sdf@fomichev.me>
>=20
> Recently added iperf throughput runs (918696-924166) have not been stable=
:
>=20
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":99.60508=
305201279}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":90.65816=
851430006}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":92.02795=
621872379}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":98.78863=
365714747}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.3815=
7195808748}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":93.64137=
239021106}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":101.7357=
8035463773}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":78.15304=
223077422}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.7953=
6587818043}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":91.48843=
017237692}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":75.27885=
187718259}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.5323=
033205535}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":92.04284=
599832805}
>=20
> Compared to kperf devmem:
>=20
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.588}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.63}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.606}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.594}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.54}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.594}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.552}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.561}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.616}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.63}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.532}
>   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.62}
>=20
> This is most likely due to --pin-off we are doing with kperf. So replace
> iperf with kperf (add regular and zerocopy variants).
>=20
> At the same time, add closed loop RR stats to estimate the amount PPS
> we can take (so I can follow up with open loop RR).
>=20
> v3:
> - rebase on net-next, pass sw_test rather than nsim_test to
>   NetDrvEpEnv in rr.py and stream.py, as commit 4a8b57fed52a
>   ("selftests: drv-net: rename nsim_test to sw_test") renamed it
>   (Willem)
> - add Bj=C3=B6rn's Reviewed-by
>=20
> v2:
> - fix the ruff UP045 warnings (Willem)
> - send with matching From and Signed-off-by addresses (Willem)
> - say that the first value kperf reports for each metric is kept, rather
>   than the values of the first flow (Sashiko)
>=20
> Stanislav Fomichev (4):
>   selftests: drv-net: kperf: support request-response tests
>   selftests: drv-net: add a closed-loop request-response test
>   selftests: drv-net: add a kperf stream test
>   selftests: drv-net: remove the iperf performance test
>=20
>  .../selftests/drivers/net/lib/py/kperf.py     | 33 ++++++++++++-
>  .../selftests/drivers/net/perf/Makefile       |  3 +-
>  .../selftests/drivers/net/perf/iperf.py       | 23 ---------
>  .../testing/selftests/drivers/net/perf/rr.py  | 47 +++++++++++++++++++
>  .../selftests/drivers/net/perf/stream.py      | 40 ++++++++++++++++
>  5 files changed, 120 insertions(+), 26 deletions(-)
>  delete mode 100755 tools/testing/selftests/drivers/net/perf/iperf.py
>  create mode 100755 tools/testing/selftests/drivers/net/perf/rr.py
>  create mode 100755 tools/testing/selftests/drivers/net/perf/stream.py
>=20
> --=20
> 2.53.1-Meta
>=20

How serious are the Sashiko Medium findings. Fix in v4, fix separately,
or safe to ignore? In particular zerocopy test while falling back onto
copy when prereqs are not met.

1. Patch 2/4 (rr.py): _report() passes optional KperfResult RR fields
(defaulting to None) directly to ksft_metric(), so a parse miss silently
passes with eight null metrics and no kperf log dump. Please validate the
expected RR metrics before calling ksft_metric().

2. Patch 3/4 (stream.py): tcp.zerocopy passes --zerocopy-rx without
configuring the can_map_frag() prerequisites (tcp-data-split,
hds-thresh=3D0, rx-gro-hw/MTU) or checking mapped pages, and ran slower
than copy in v2 NIPA. Please either configure/verify those prerequisites
(skipping when unsupported) or drop the zerocopy variant until the
follow-up setup/kernel fix is ready.
