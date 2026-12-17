Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529992;
	b=SR9hA237bVto3uFeXVDq09On6qc6EF6LETtrRU/U+6TgL2GzrQ57X83VieRMZORbwbph
	 alMYT0khuvO69TKy7mL1lAg9MqLT6FqlqpmczQCFeC5r7AeOb+1YkX6zHNvTE1ijH6KT5
	 bEu3hC6lQOgtBVF65VcW5NsJaR+uwjgv0qQ6jtqskqtMr77c9CCZJm/RubLxXX+KxKosj
	 1PsAEjUT+fAObc666NRw08FeZTpoZW1Ce9/QZEPb50ZHHHCXit91pjcuuZKuv8XyIUsMq
	 6i3EWxxU2KNWB06crmIbQOyMbhZCbXy8gQq1+Wt6yTFxOgnKRuQ7k2ReIAy7j+Sj7lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529992;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uYMTKWmJJtyRGqc9wzjfzqEWpSI6Qpb3aNXzdanO0+Y=;
	b=o/NYfNXvTEUw6j63XRtIzeAqAe1s1Tswcf4p5Gj7SHCOuMvRvnVrOBvnlLF4Eyp3MCv1
	 wPfJyR3l+8pd00/q1yDxScCAKiyhtHYbrfE7mtPJ8ADnY7vnV2O4X700fEDJPziUwMn+x
	 /+R1N4IRsVmeTg19t43G+PSAi+o133YaE0ymgWV0bybFe5Nn63diNffApTZHzMJWBGIhp
	 l+aNQGBO+4iS75Y9lQWu3OJGuOqJT1v96p4b2EjZcpKT5Gj5iOfZGx4OkQCTiK/rdDadE
	 HQSWKqAmkL/DaxPfmLP/TDCohoPJ6MDhzBdJ6qKOCZ2YA3RR/t9mbs0xkE+hTsSvy2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T87N2mTD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65752606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T87N2mTD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AF301F008B4
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797529992;
	bh=uYMTKWmJJtyRGqc9wzjfzqEWpSI6Qpb3aNXzdanO0+Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=T87N2mTD79E02L7KGbI9RSAOZ0rFJX1Tra5Y4M1A9ghUP4/zlMpHP9ag0ALzQLoAv
	 4+T0m+PSX+9kkbeIBRpX2HKUU8MBzRPOBwmvfqnli0pxzUNYtxXioZmg7ReVez2JNy
	 rpd0jl76YXp1K0skOLcZykxjPYAbkScsu8fw07fhtw5Y29J9FhePRTydzVfu+Lztsp
	 i4jiC/qmwJ6lLjdN+MyAx1F3+rE+aws9LesUo9MEmUXB5wRfYgPqfOwliBlNyTA5pM
	 Gp0xY+hZvp9K/PtcaQPSBdNRvW6TPEvXMJ04OofancS/aDf4zcI5QtvDJOynqTCZPe
	 km1L81d26gG/w==
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-716c0217635so1015950eaf.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:53:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGtiM44DMWiDH5o3tKlCAmUXlsD7ShPfG/wtgvIGir9p6hFxphgLwKYVP12owKn496EH8iSlb0z7lu2Bec=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnrgrk8vG0R1u4BDTGsVZIrCsrr3UJjhuKANrk0yWJQ0R+FNrk
	sI6cmUbeS0jv9MbBA5lrha+9koCFTujD83qYve8GjwyII7TU11qW7hCXJcRx8OKxHaRaLw8UZes
	mc5BhABvIT375xCgjgX9clWSWIVy2pM0=
X-Received: by 2002:a05:6820:3106:b0:725:34f5:39b8 with SMTP id
 006d021491bc7-72534f5482cmr1620235eaf.69.1797529991322; Thu, 17 Dec 2026
 09:53:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217171338.1107500-1-jbt24@mails.tsinghua.edu.cn>
In-Reply-To: <20261217171338.1107500-1-jbt24@mails.tsinghua.edu.cn>
From: Eric Dumazet <edumazet@kernel.org>
Date: Thu, 17 Dec 2026 18:53:00 +0100
X-Gmail-Original-Message-ID: <CAL4WiioqVj9H4EY=QLwPF-LoCmKJh8+w7FMF_gMsDioM3ZbYyA@mail.gmail.com>
X-Gm-Features: Aa3M54pgTFyvmSXEgNm01ka0p1WvLZZL0vAPxzzt8IhPqQPLRB74TpzkOfhK-2M
Message-ID: <CAL4WiioqVj9H4EY=QLwPF-LoCmKJh8+w7FMF_gMsDioM3ZbYyA@mail.gmail.com>
Subject: Re: [PATCH net] net/sched: sch_fq: avoid signed overflow in band
 credit refill
To: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 17 d=C3=A9c. 2026 =C3=A0 18:14, Baiting Jiang
<jbt24@mails.tsinghua.edu.cn> a =C3=A9crit :
>
> Commit 29f834aa326e ("net_sched: sch_fq: add 3 bands and WRR
> scheduling") refills int pband->credit in fq_dequeue() with
> min(pband->credit + pband->quantum, pband->quantum) using fixed weights,
> and commit 49e7265fd098 ("net_sched: sch_fq: add TCA_FQ_WEIGHTS
> attribute") exposes signed 32-bit weights in [FQ_MIN_WEIGHT, INT_MAX].
> If pband->credit > 0 and the sum exceeds INT_MAX (e.g.
> weight >=3D 0x40000000, or on the next refill after lowering a weight fro=
m
> INT_MAX via fq_change()), the addition wraps negative and min() selects
> that negative debt instead of pband->quantum, starving the band.
>
> Since commit bc21000e99f9 ("net_sched: sch_fq: fix incorrect behavior
> for small weights") resets retry =3D 0 whenever pband->credit <=3D 0,
> setting all three weights to 0x40000000 with a low maxrate lets a
> CAP_NET_ADMIN user (including in a user and network namespace) leave
> band 0 with slightly less credit than bands 1 and 2 after dequeuing one
> packet from band 0; once a second packet on that flow is throttled, at
> least one band refills to <=3D 0 on every pass, so ++retry never exceeds
> FQ_BANDS and fq_dequeue() loops forever under qdisc_lock with BH
> disabled.
>
> Clamp pband->credit to at most zero before adding pband->quantum:
> min(pband->credit, 0) + pband->quantum. On refill, non-negative credit
> resets to pband->quantum without overflowing and negative deficit
> (<=3D -1) adds pband->quantum <=3D INT_MAX without overflowing, preservin=
g
> multi-round deficit repayment for small weights without imposing a new
> UAPI upper bound on TCA_FQ_WEIGHTS.
>
> Found by a formal verification tool under development, reproduced and
> tested with a local in-kernel ARCH=3Dum KUnit + KASAN test against
> unmodified net/sched code without error injection (covering band
> starvation, dynamic weight reduction, small-weight deficit regression,
> and the two-packet throttled loop, which timed out in UML before the
> fix); tc-testing selftests were not run.

KUnit mention/use is weird, we prefer tdc, our standard regression
tool for net/sched,
as this is pure user space, no kernel changes needed.

I reproduced the hang here, in a VM (virtme-ng), in a network
namespace:

ip netns add t
ip netns exec t ip link add d0 type dummy
ip netns exec t ip link set d0 up
ip netns exec t ip addr add 10.10.10.10/24 dev d0
ip netns exec t tc qdisc add dev d0 root handle 1: fq \
weights 1073741824 1073741824 1073741824 maxrate 1000
ip netns exec t ping -c 2 -W 0.01 -i 0.001 -s 1 \
-I d0 10.10.10.1

On an unpatched kernel the second packet is throttled and fq_dequeue()
spins in softirq with the qdisc lock held and BH disabled; the VM is
wedged and never returns from the ping. With your patch the ping
returns immediately and the box stays alive. A plain qdisc (no fq)
with the same ping returns in 10ms, so the hang is really the fq
refill loop.

Reviewed-by: Eric Dumazet <edumazet@kernel.org>

Note to Jamal: I can send later the tdc patch for net-next

    selftests/tc-testing: add test for sch_fq band credit overflow

    fq_dequeue() refills a band credit with:

            pband->credit =3D min(pband->credit + pband->quantum,
                                pband->quantum);

    where both fields are int and TCA_FQ_WEIGHTS accepts any weight in
    [FQ_MIN_WEIGHT, INT_MAX]. With a band weight of 0x40000000 and a band
    that holds positive credit but has no runnable flow, the addition
    overflows to a negative value, starving the band. When the three bands
    are out of phase, the refill loop never terminates and fq_dequeue()
    spins forever with the qdisc lock held and BH disabled.

    Add a tdc test that sets the three weights to 0x40000000 with a low
    maxrate and pushes two packets through a throttled flow, then checks
    the qdisc is still present. On an unpatched kernel the cpu locks up, so
    a failure shows up as a tdc command timeout/abort (or a soft-lockup
    splat with softlockup_panic=3D1) rather than a clean "not ok".

    Tested with virtme-ng: the test passes on a kernel carrying the credit
    overflow fix, and hangs the VM on an unpatched one.

    Signed-off-by: Eric Dumazet <edumazet@kernel.org>

diff --git a/tools/testing/selftests/tc-testing/tc-tests/infra/qdiscs.json
b/tools/testing/selftests/tc-testing/tc-tests/infra/qdiscs.json
index 556a1dda104728c14ffe6690c45b6d35aa792729..ef40ae528e30cf61a74775617f7=
dca8c6f279c43
100644
--- a/tools/testing/selftests/tc-testing/tc-tests/infra/qdiscs.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/infra/qdiscs.json
@@ -1168,6 +1168,32 @@
             "$TC qdisc del dev $DUMMY handle 1: root"
         ]
     },
+    {
+        "id": "b1a7",
+        "name": "FQ with maximal band weights does not loop forever
refilling credit",
+        "category": [
+            "qdisc",
+            "fq"
+        ],
+        "plugins": {
+            "requires": "nsPlugin"
+        },
+        "setup": [
+            "$IP link set dev $DUMMY up || true",
+            "$IP addr add 10.10.10.10/24 dev $DUMMY || true",
+            "$TC qdisc add dev $DUMMY handle 1: root fq weights
1073741824 1073741824 1073741824 maxrate 1000",
+            "ping -c 2 -W 0.01 -i 0.001 -s 1 -I $DUMMY 10.10.10.1 >
/dev/null 2>&1 || true"
+        ],
+        "cmdUnderTest": "ping -c 2 -W 0.01 -i 0.001 -s 1 -I $DUMMY
10.10.10.1 > /dev/null 2>&1 || true",
+        "expExitCode": "0",
+        "verifyCmd": "$TC qdisc show dev $DUMMY",
+        "matchPattern": "qdisc fq 1: root.*weights 1073741824
1073741824 1073741824",
+        "matchCount": "1",
+        "teardown": [
+            "$TC qdisc del dev $DUMMY handle 1: root",
+            "$IP addr del 10.10.10.10/24 dev $DUMMY || true"
+        ]
+    },
     {
         "id": "7a5f",
         "name": "Force red to dequeue from its child's gso_skb with qfq le=
af",
