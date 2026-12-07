Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617403;
	b=ckoCuYIr8R40VarLnSFW6k0xE7vHi4QA59sIKPd0gVMtQMgUe2uHP4cSkBPrNmxMo8Ip
	 FHpuKGU9uA2vivkw4nH5Od7pIgcVRWrkRpSpQcJFXRTVzmoPqfmCRRbx+sPyec6CycNTH
	 srx7rTKFEfGWqkHH7qn/RLYodDpZYO6r5K5uL7GmeVV6lqqC+SO0kYeCY+h0uRxq0c2lw
	 CUpHvS8WQ+A6o8NboctkbONswD13ogPw3QQmKnR6/AKG4raLiRyjstlkMHFsqS06xmqDI
	 nD0urbMHz5CSIq6nwWqdcx8YwUPruhWJL2M/49dLMQbtORVp0UiWMuQRn+//tFs4IvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kU4OkzCwUG4GgsqwUZ6hH8SzoYg/Dyc9LyV+uiHUb0s=;
	b=EOuSbs606N9RBIn68FFQxnWDM81MNUtv7+Nbl/KhTHsHJirds7PY7D+4PKL7OjKzIGfj
	 j+UrAxYvmcAJLfnDvSURlVcrjh/buf53Py2t1+MrlDLUOc7ImAzz+b+YdChFLW+QHHBSq
	 bmeLujTMikdOl4BBk+TVt6a7VpwQETeZwyoqzTkSXljkyrnc4rk0tip59Uq+JdlveaO0+
	 ZBI2n6zSTsJdwLXj2cyybUgMN4SWtWlbTZMW/AjF5QQ8J98UQcqpUFKfZDRCa+7T8osC6
	 4LmpC5hQ8Hs4hVtnyP4I4CWawl0qBxab4kF9wjMKPlQRLF4PwwcNKPixExic4I71WQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=AnCfTpYP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0026606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0026606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=AnCfTpYP
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so3814217a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:23:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796617400; cv=none;
        d=google.com; s=arc-20260327;
        b=MfhY62kyDErLJyjFdr3w1PyjL7SUY8potoJkF9Ubl27aju/oV+VKh8245K57sNSyN6
         lk9ihBegQE1x+GqOsATs3LZBWn2jR3XNxtqq4Sqipve120tQ7/YFZuudmYnimEmMa5Id
         bJp+ROu/gRg14f4z9x5v/wcWBEm4/XoueGkUb2MvMIfMjtn9YJYO+YzP6u/Limo4s2wd
         +0vGtbiFgJPCMLuyRMvYA+QUTEhK5GPm8sAi4/7h7wMLuZ+4kdC4tKKwIMCeZneqhYcX
         YMEzxmTJ2fLs+qzY1HEqTGIB8bkCPY//EkQuH1NwaQ5mn8rIRHC0neIdUtPg3nhIURTO
         7UBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kU4OkzCwUG4GgsqwUZ6hH8SzoYg/Dyc9LyV+uiHUb0s=;
        fh=fFgZ0LoV7ENXDI77VfTLFCY0wGzWLDWz4hksAuNH7uE=;
        b=iTXuZiM60Z5Oyw7YCxAqHnu2K/yc3Io2LpkV/q0qkjmEpxKIR/V7EhjqMDzIZzZd2a
         FyVY17OEXEJZZ3Lua/j3m/PtSN8D27gFTH/UkLNLnfpXXYn6k4BraZwrbKF3re2PspgN
         ongbey50S4tzJ9wWQj8GNnSvIG3Cgf6aWNHrXDoLjJGV31hUaFFyCInXAtuwNw/MLZbp
         hjfehxgpaaaq6K9skaFxZjr17wTrbyKTtIGVxNL8oA+VzJSK1l3l0XLsQrzPcw+yRv9s
         WMmAVExNvJCrzyRp3PgV58PJqIpoyuLtYgt0x9tl3a2spxBS7ToRU29QCOCVnysJ61lo
         eG1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796617400; x=1797222200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kU4OkzCwUG4GgsqwUZ6hH8SzoYg/Dyc9LyV+uiHUb0s=;
        b=AnCfTpYPf/8H2vxe8yxZ1D1UNG9yWGSpDPjdI0M8RQiM7j79oXSyowN5C3V7cKD/cE
         fCEfDQFbBsqJFC5chwWmnv+xYYQy4HvZEtzgRuGGOV1cfeXFU90ssm90YDjkHiqL0n14
         kk7u2A6dq2nf3AHbUFRm88BlQihey5j66oM+A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617400; x=1797222200;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kU4OkzCwUG4GgsqwUZ6hH8SzoYg/Dyc9LyV+uiHUb0s=;
        b=FYBHwaSChvN1CI8a6AceecxMXW6Fq8uXZ+zZws75u3NQ8nMo7py3XgLGc6CCij4A7x
         rTa9SEzo2kTEdMcWHK3BHFG6ICcA0MIYTuNE8/M74BnTTFXjxXL6HOvEp3/ywRFzfxnl
         msWGiys7PQ/4d4oAciMRN/bHkoKw5AdI0hJlYwGO+uKjl+keunvoDslwiyVMPZetx9Wo
         e3kco3O0fYQ1Qo3DP7YjR3lChNgVHWnreAxm8citdDvcUKE/I+aJn0JEM5TKfNRBTqq1
         1Ov9hmZYPF6wDXI32Na1VAEoRJ1W7w8w41XZdZdwr6Ayh6N2Ito7gg/QdIgj/77W05f9
         AB7Q==
X-Forwarded-Encrypted: i=1; AL+hErFVSJVWQn/h/PShzXCHcA7PBW8J9+ZZTKFA2xS6A1U8pNpkgkIZVSl0PjzwE3LE7SqIs4alu2U2RQWrJqo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGloSZhvxwwxMcTDsKJoT0vY/X2Zn921HlocB9gTOtuu1YCKbf
	ZUM3K4xD57Y1nOKurjbEEtUC/n/j4cV7MP6L9dhbsEnwdtDwiw5C3EC7FEjX/sR0zin9vNQi6cH
	dTQKnq4lqKFENV5Pn+O1rhTBViMOpbTCZfFnJokGDwA==
X-Gm-Gg: AZFdTZcTRui87Gux2yJySQEQgFSK6CTvzQMP6j5L/UBKLqfwLYUucZfa6zYuo0MluEa
	ojfAYyEWiLQZlPLtd5IDgm38mgZ1T5TY3aP+d0UzlrLnbtlA7HpBx7z+PWAQWpnA+xOv6tTD1X9
	KJ1m/PnnPTSnxig/mNqdoiz+bbgtUJJ0Ertq4Lt+xpiJAznJ17VkCiaDMch8EpRxiivgLCcKRa1
	4C3ArVTSOQ9OPlA1eiJXg/tTnpb23sVbe7+BoKD6BKci1nUEbgxE3SzJ2GU78KBpOqNgqXvOvU2
	EjkQwCYj88vixMnlNy0WyvR1R2B3zcsvDd/Rsbs92uHSky8TDAs20zOATzkdLqvTQUimEcGhr0c
	p1fjprhTHnxm1lOXdXUvyjOAqXjFMrSyK6wytsDuFLCYaxM/5AOb8KU/wH2XECFbTPo87+3GEzc
	x/TbSQpM/SY2tg8frNCaQWb42drSAlkVcVymM07AesDJhOt81XWixIis0=
X-Received: by 2002:a05:6402:4596:b0:6bb:64cc:b969 with SMTP id
 4fb4d7f45d1cf-6bcc16437dfmr4863122a12.10.1796617400165; Sun, 06 Dec 2026
 20:23:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112075445.3555341-1-piyus@iiitd.ac.in> <willemb.24906a6726805@google.com>
In-Reply-To: <willemb.24906a6726805@google.com>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Mon, 7 Dec 2026 09:53:08 +0530
X-Gm-Features: Aa3M54puzj8gdoAWzH4R3w2OcHqEiQ8IG1he6adFWWolps7Mwd7Dv_hYh31Hfe0
Message-ID: <CADq=QSy6rR4akoUDms+FT+V49v6FJv0Xxhiwb0vVOND5o4Yb5w@mail.gmail.com>
Subject: Re: [PATCH net] net/sched: act_csum: bound the IPv6 jumbo payload length
To: willemb@google.com
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, netdev@vger.kernel.org, 
	davem@davemloft.net, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, linux-kernel@vger.kernel.org, 
	Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you so much for reviewing our patch! Commit f544de87c3ee
resolves the crash from our Nov 12 report
(https://lore.kernel.org/all/20261112075159.3552470-1-piyus@iiitd.ac.in/),
so we won't send another version.

Best,
Piyus

On Mon, Dec 7, 2026 at 9:21=E2=80=AFAM <willemb@google.com> wrote:
>
> Piyus Kedia wrote:
> > tcf_csum_ipv6_hopopts() takes the payload length out of a hop-by-hop
> > jumbo option and stores it unchecked:
>
> >       case IPV6_TLV_JUMBO:
> >               optlen =3D xh[off + 1] + 2;
> >               if (optlen !=3D 6 || len < 6 || (off & 3) !=3D 2)
> >                       /* wrong jumbo option length/alignment */
> >                       return 0;
> >               *pl =3D ntohl(*(__be32 *)(xh + off + 2));
>
> > tcf_csum_ipv6() then hands ipl =3D *pl + sizeof(struct ipv6hdr) to the
> > per-protocol handlers as the extent of the packet, so a 32-bit value
> > chosen by whoever built the header reaches the length they read.
>
> > Both guards downstream fail on such a value.  In
> > tcf_csum_skb_nextlayer(), ipl + ntkoff is an unsigned int plus an int, =
so
> > an ipl just under 2^32 wraps to a small number and pskb_may_pull()
> > succeeds without pulling anything, while ipl < hl stays false precisely
> > because ipl is huge.  tcf_csum_ipv6_udp()'s UDPLITE arm then admits any
> > 16-bit length, since ul <=3D ipl - ihl compares against ~4.29e9, and
> > csum_partial() reads that many bytes off the end of the skb.  (The plai=
n
> > UDP arm is not affected: it requires ul =3D=3D ipl - ihl.)
>
> > With payload_len 0xFFFFFFCA, a UDPLITE header claiming 60000 bytes and =
a
> > 704-byte skb, KASAN reports:
>
> >    BUG: KASAN: slab-out-of-bounds in csum_partial+0x103/0x1f0
> > lib/checksum.c:119
> >    Read of size 4 at addr ffff8880259642c0 by task syz-executor/13111
> >     tcf_csum_ipv6_udp+0x19e/0x250 net/sched/act_csum.c
> >     tcf_csum_ipv6+0x63c/0x780 net/sched/act_csum.c:549
> >     tcf_csum_act+0x34d/0x480 net/sched/act_csum.c:601
> >     tcf_action_exec+0x109/0x390 net/sched/act_api.c:1161
> >     tcf_classify+0x13d/0x440 net/sched/cls_api.c:1875
> >     tc_run+0x31a/0x460 net/core/dev.c:4491
> >     __dev_queue_xmit+0x1a7e/0x2390 net/core/dev.c:4890
> >     ip6_output+0x280/0x400 net/ipv6/ip6_output.c:248
> >     rawv6_send_hdrinc+0xb90/0x1170 net/ipv6/raw.c:663
> >     rawv6_sendmsg+0x10d3/0x1260 net/ipv6/raw.c:908
> >    The buggy address belongs to the object at ffff888025964000
> >     which belongs to the cache skbuff_small_head of size 704
> >    The buggy address is located 0 bytes to the right of
> >     allocated 704-byte region [ffff888025964000, ffff8880259642c0)
>
> > The packet is generated locally through a raw AF_INET6 socket with
> > IPV6_HDRINCL and leaves an Ethernet device, so skb_network_offset() is
> > non-zero and the sum above wraps.  Reaching it needs a clsact qdisc wit=
h
> > a csum action carrying TCA_CSUM_UPDATE_FLAG_UDPLITE, which is
> > CAP_NET_ADMIN in the network namespace - reachable by an unprivileged
> > user through a user namespace.  The folded checksum of the out-of-bound=
s
> > bytes is written into the packet and transmitted.
>
> > Bound the length the way nf_ip6_check_hbh_len() already does for the sa=
me
> > option: a jumbogram carries payload_len 0 and more than IPV6_MAXPLEN
> > bytes, and the length it claims must be backed by the skb.  Once *pl is
> > bounded, ipl cannot exceed skb->len, the sum in
> > tcf_csum_skb_nextlayer() no longer wraps, and the UDPLITE comparison is=
 a
> > real bound again.
>
> > Per Documentation/process/generated-content.rst: the out-of-bounds read
> > was found by an AI-driven fuzzing harness, developed
> > jointly by Kapil Vaswani and myself, which exercised the csum action
> > under KASAN on x86_64.  The root-cause analysis, this changelog and the
> > patch were written with the assistance of a large language model,
> > and reviewed by hand; the before/after testing below
> > the --- was run by us.
>
> > Fixes: eb4d40654505 ("net/sched: add ACT_CSUM action to update packets
> > checksums")
> > Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> > Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> > ---
> > Tested on 7.3.1 with KASAN, in a single-VM qemu rig, same .config and
> > same image before and after; only net/sched/act_csum.o and the relink
> > differ
> > (kernel build #2 unpatched, #3 patched):
>
> >                jumbo length  payload_len   before            after
> >    variant A   0xFFFFFFCA    16            KASAN, VM lost    ok, exit 0
> >    variant B   0xFFFFFFCA    0             KASAN, VM lost    ok, exit 0
> >    control     none (PadN)   16            not run           ok
>
> >    before, variant A: Read of size 4 at addr ffff888024cb6340, task 118=
51
> >    before, variant B: Read of size 4 at addr ffff88805fe8e9c0, task 955=
5
>
> > Both faulting runs reach csum_partial() through the trace above.  After
> > the
> > patch both programs run to completion with every setup step succeeding =
and
> > all four sendto() calls accepted, so the packets do travel the egress p=
ath
> > and the action simply refuses the length:
>
> >    ntkoff=3D14 pl=3D0xffffffca ipl=3D0xfffffff2 ipl+ntkoff=3D0x00000000=
 \
> >        ipl-ihl=3D0xffffffc2 ul=3D60000
>
> > The control is the same program with the jumbo option replaced by a Pad=
N
> > and
> > a UDP-Lite length of 8, which is inside the packet.  It was run on the
> > patched kernel only, since what it is there to show is that the patch d=
id
> > not break the path: the walker still accepts an ordinary hop-by-hop opt=
ion
> > and csum_partial() still runs over the 8 bytes the packet really has.
> > Only
> > an unbacked jumbo length is rejected.
>
> > Reproducer: not included here.  This bug was found with AI assistance,
> > which
> > Documentation/process/security-bugs.rst says to treat as public; the sa=
me
> > paragraph says not to post the reproducer publicly.  It is a short shel=
l
> > script plus a ~40-line C sender, tested, and available on request.
>
> > Conditions it needs: a clsact qdisc with a csum action carrying
> > TCA_CSUM_UPDATE_FLAG_UDPLITE, on an Ethernet-type device, with the pack=
et
> > locally generated so that skb_network_offset() is 14 and the sum in
> > tcf_csum_skb_nextlayer() can wrap.  CAP_NET_ADMIN in the network
> > namespace,
> > which CONFIG_USER_NS makes reachable by an unprivileged user.
>
> >   net/sched/act_csum.c | 25 +++++++++++++++++++++----
> >   1 file changed, 21 insertions(+), 4 deletions(-)
>
> Commit f544de87c3ee ("net/sched: act_csum: reject over-long packets
> before adding the offset") has already landed in net and conflicts with
> the tcf_csum_skb_nextlayer() change here. Please rebase on current net
> and repost only what remains needed (targeting net if a concrete bug such
> as pl + sizeof(*ip6h) wrap still triggers, or net-next for stricter RFC
> 2675 jumbo validation).
>
> pw-bot: cr
