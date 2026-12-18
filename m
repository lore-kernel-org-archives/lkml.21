Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614333;
	b=o2flfBhDs2XnGh57Aqqg3KvjE5ku5sS5MWyCYnpNTPPPO22tEyoRlY16re58k3Jp/cju
	 tHRsLh5PhoRSH8/jT8YsJmjFMV2s6utmO5m5WYLmkMdXBJ/rSX848IPBmq6UjJG5S9Oqf
	 Zy9V0ogRzYWqU1wBhlOw1CylwgDCmKhXg0dDtPDgK7ORml/GBXk91FmbfBePcZn0Oa2+z
	 W9b4dE39FSI3pfMC3GDqMHvn/+fE4940wv2GeScpn90QuDvv6qFh6cvj7V1MjNtlDhmLu
	 QIKmsKpPr4zKE9Z/AYSgvbtIP1WzfYVfgeEHWlrEwcg0qSn7SXIkyFoF7Xf3W8onApA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=+rqYrWlzPmwpCzUpWSRObwtUS/fl7WD+/v12Lp6S3Bc=;
	b=x1tkX1dEWZoyGiK7EDj6jTv5gytyqbJ6xEZ7DurG/WZNxyLjBVoG5hV1j6LRhd5JdfDe
	 WDGpJlJiMnk63BBFIRWwx7yM2pHp5dfNafUaAr9COo+Vt0IP2aV6XwvbZAFPg0Sza9/+b
	 H5EnnMV2h6N7vI4mumni1hhvPr1ovVcIJrQqEMSqorRqqkdqXC8950AmhbypqEVkNNZ3I
	 oofgH3GXfTFj+2dypHLeTPvCC+8dvG/KXzZAx8VFhjQPQSXM8uBCq+/UegJVj8p92fw15
	 UacMci0sLelYLb1QfnfdBsIuAaiagzE6dEK2Pj8+6OgRpoEaWbaPZKpOMS7g1D5lIXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivh6z8eb;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CFBF606AF0B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:18:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CFBF606AF0B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ivh6z8eb
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so712330c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:18:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797614331; x=1798219131; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+rqYrWlzPmwpCzUpWSRObwtUS/fl7WD+/v12Lp6S3Bc=;
        b=ivh6z8ebc1J2fNOO3GswMI7gBAT9Y2aLDcKg2rDObRuZ131m0xJK74cv8qn2SDG5a1
         0LosG4K9FaoCZRqA2C6E+fkwQtc5SAXSH5r4x4kKmI/BRVlC0RcBK9F6xT7x0z13s2Dl
         bBibLforrbdmDa9yQWZ3ZnIbKMAHgLvWnzvwUwYPb4O2EcBmYzjLK0r6X14otM6FlTpS
         ojzipxjYf6wzw/LKDDgvb+ZMzUHQEsiv8DBBypj9EGXW0h4stDBKqsNAlDR5dbKaHUbc
         mhmdQ3Cc2Z3fEP6V5wmJCGM0Nrba9Ur2B+GId26211xJz2l+Tbcm2kituAp4E65wmIRI
         4uPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614331; x=1798219131;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+rqYrWlzPmwpCzUpWSRObwtUS/fl7WD+/v12Lp6S3Bc=;
        b=hF6Z2JdctIQBXdkak0QF8y1zZV57mVrI3DfYuI61mxFVOA3o2+daUR0TVgPjrtpPZe
         X8wf/wrj0cT65OuDrkHyys53gd4VEotJi7tZruZ8UNHBKVnK8NPoPIDCGVgbRK/jh7yR
         Q9k9CIzMKX4rF9bm8bASeGqB4qXUBlt8pP1kjfdLVYgrMVD+DzxxsAwbLgmZ6Hggdg0W
         q2oL0p121qAUrDH049mrDZ+SoK4N+ue0cbpF3XyGa95ck8skZRnbDBjvsyCN3d6wL1Kd
         6fRPd7ghfjngK3W66neASMkCdj/xJfwOU79q5XBK8IQBoOK3bvwp105379uBI4PoG1Fx
         ywCg==
X-Forwarded-Encrypted: i=1; AL+hErGsEOsEGsoArUGicHMPQlYknPrumA4ExcXfDDtk4EF4AXeS7nNv1idPlLeXKtofJBvUKjOmwAemz61hAWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEx8UMPznn9bOQ07gD6b3PRM1YH38IlB6CyIO1CyXDU1H0l/1n
	bafo3XqB6oGCjNs5+94Y9WynRDg2RnD4bG1AStIWM7PloLPjK2Gl4sVh
X-Gm-Gg: AZFdTZd3VSVPjv38oaxMDgjACgN6xZAeADuHQUVMrlr4YF7UU+lyhe9ysyLerjKfxut
	CZvMgDRfux5P3LiRgcSdlXaD5gL5gwLhQRrBFKeFswQzTu3QYa7kqnWbv1UFyu3tSiB2v7lkNxl
	GtgkEbaaJkQXLTR/FEWcxJU/b8t8Khd8UlbkFOoDgw0nXTWYtKoZJpwwyPveig+0BJT8ehGIs63
	hsqMopgbGiMO8ZKOx8xi/b76DHbuxtfD9o5dC2APiTXgmSMMj7TSxkaKHSEFdI6nJTPPLLnW8iH
	8ipJaXYDn9Yg4SigvCusGTMOrt/2l0HVhLiKIfmss9DfsOPMz850WxPXg+KjeQ/LnSohTkpskeT
	zTAKH0+zzf+EmiKAMX145bVSp1cjT1HtzQI7snYpRCzVAJgzRqINAtws5WpvucWK2bBsLJd37F7
	/iVJqj5Z0Hnv/WjgRRBZOfvfGL9Efij0eLyRarO7hc7KajksesZ9ywzPgH4oOxb1lOeZP4+EJpI
	bOcMjqge4vWJXzN3EC89Ef3gQ/r/0QKJghbiVYhxt5Ukgttlu7PpRKJBIcFI8xWMBXzCMpzadut
	NpQGnJjzNrf6RTi1ggpcim+Ub1zZrvhFgWiPLZPB/3Ol
X-Received: by 2002:a05:701b:464e:10b0:1b6:233a:65 with SMTP id a92af1059eb24-1bc08bcaa1fmr5674561c88.14.1797614331009;
        Fri, 18 Dec 2026 09:18:51 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:74::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm28396878c88.4.2026.12.18.09.18.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:18:50 -0800 (PST)
Date: Fri, 18 Dec 2026 09:18:46 -0800
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@google.com,
	kuba@kernel.org, pabeni@redhat.com, andrew+netdev@lunn.ch,
	edumazet@kernel.org, shuah@kernel.org, bjorn@kernel.org,
	sdf@fomichev.me, maciej.fijalkowski@intel.com,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v3 0/4] selftests: replace iperf with kperf and
 add RR
Message-ID: <ayVq9lTz4UPfH7Zf@devvm16445.scu0.facebook.com>
References: <20261209172046.715934-1-sdf.kernel@gmail.com>
 <willemb.1e0237b31d9e9@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <willemb.1e0237b31d9e9@google.com>

On 12/16, Willem de Bruijn wrote:
> Stanislav Fomichev wrote:
> > From: Stanislav Fomichev <sdf@fomichev.me>
> > 
> > Recently added iperf throughput runs (918696-924166) have not been stable:
> > 
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":99.60508305201279}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":90.65816851430006}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":92.02795621872379}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":98.78863365714747}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.38157195808748}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":93.64137239021106}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":101.73578035463773}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":78.15304223077422}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.79536587818043}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":91.48843017237692}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":75.27885187718259}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":103.5323033205535}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":92.04284599832805}
> > 
> > Compared to kperf devmem:
> > 
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.588}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.63}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.606}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.594}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.54}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.594}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.552}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.561}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.616}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.63}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.532}
> >   ktap-metric-json: {"goal":"higher","name":"throughput","value":185.62}
> > 
> > This is most likely due to --pin-off we are doing with kperf. So replace
> > iperf with kperf (add regular and zerocopy variants).
> > 
> > At the same time, add closed loop RR stats to estimate the amount PPS
> > we can take (so I can follow up with open loop RR).
> > 
> > v3:
> > - rebase on net-next, pass sw_test rather than nsim_test to
> >   NetDrvEpEnv in rr.py and stream.py, as commit 4a8b57fed52a
> >   ("selftests: drv-net: rename nsim_test to sw_test") renamed it
> >   (Willem)
> > - add Björn's Reviewed-by
> > 
> > v2:
> > - fix the ruff UP045 warnings (Willem)
> > - send with matching From and Signed-off-by addresses (Willem)
> > - say that the first value kperf reports for each metric is kept, rather
> >   than the values of the first flow (Sashiko)
> > 
> > Stanislav Fomichev (4):
> >   selftests: drv-net: kperf: support request-response tests
> >   selftests: drv-net: add a closed-loop request-response test
> >   selftests: drv-net: add a kperf stream test
> >   selftests: drv-net: remove the iperf performance test
> > 
> >  .../selftests/drivers/net/lib/py/kperf.py     | 33 ++++++++++++-
> >  .../selftests/drivers/net/perf/Makefile       |  3 +-
> >  .../selftests/drivers/net/perf/iperf.py       | 23 ---------
> >  .../testing/selftests/drivers/net/perf/rr.py  | 47 +++++++++++++++++++
> >  .../selftests/drivers/net/perf/stream.py      | 40 ++++++++++++++++
> >  5 files changed, 120 insertions(+), 26 deletions(-)
> >  delete mode 100755 tools/testing/selftests/drivers/net/perf/iperf.py
> >  create mode 100755 tools/testing/selftests/drivers/net/perf/rr.py
> >  create mode 100755 tools/testing/selftests/drivers/net/perf/stream.py
> > 
> > -- 
> > 2.53.1-Meta
> > 
> 
> How serious are the Sashiko Medium findings. Fix in v4, fix separately,
> or safe to ignore? In particular zerocopy test while falling back onto
> copy when prereqs are not met.
> 
> 1. Patch 2/4 (rr.py): _report() passes optional KperfResult RR fields
> (defaulting to None) directly to ksft_metric(), so a parse miss silently
> passes with eight null metrics and no kperf log dump. Please validate the
> expected RR metrics before calling ksft_metric().

Let's deal with this one when it happens? Maybe, presumably, this is
for the failed kperf runs?

> 2. Patch 3/4 (stream.py): tcp.zerocopy passes --zerocopy-rx without
> configuring the can_map_frag() prerequisites (tcp-data-split,
> hds-thresh=0, rx-gro-hw/MTU) or checking mapped pages, and ran slower
> than copy in v2 NIPA. Please either configure/verify those prerequisites
> (skipping when unsupported) or drop the zerocopy variant until the
> follow-up setup/kernel fix is ready.

Yes, it does currently run slower, I will follow up with fixing the env
(and then we'll track perf to make sure it does not regress, or maybe
add % mapped parsing as well, not sure yet). (and there is that pp
issue I think you should be aware about)
