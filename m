Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798777219;
	b=YcEj7q0j8bK08S1JexGJiIynKER1ebrYpda3l/9xDtQHHnrmLLf21SNr7ESpGCnheGi3
	 Nl5dQhmN3yluaINz1OJfXIeJhJd+WvLSeLE3YzuXroNNc0hOa/Rr7IxBlpQAyFExzrjyn
	 Od4vmQC2yiDtBRxbuxuenGS3LjNFeEWKGHSBiIK3QcxpTePItJl11yzTcFjOS1Ywwa86T
	 OO0aabNKSIzg0g29TOnlzkvERl+v2QC4841YjDuO18TbyGednF8Z9DlcMZPM/9qSAN0Gl
	 7mwymJCjHX/EpFlMy3VtsRwKTUdICZaKJZFl/wOmZaIkBgc6W2avKAd5PwXmwFCPCUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798777219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Content-Type:Content-Transfer-Encoding:Mime-Version:Subject:
	 Message-Id:Date:Cc:To:X-Mailer;
	bh=UJS5fX6SZQx8ggdArshP8aRPuKBdVtuTunk2T+6YF8U=;
	b=g7pIuPaUP9viFTkIDBjHaWgA1FEbw5rm2Iixw8SuCQnl0ODPv1pcwrgx31psD7MXL2ru
	 Fxav8FpKJxxwFOhbVWWZbasDhK0xNwf/XjM1qs56ihDf3mIJRn2HuG4ny7VHQd964w8cS
	 bCKLCLksEj+bkderfCcDDj9iy0Pn5p8vksRGF3XaUufr+kFyu8+F2LOgnDBNuNqV4SCMl
	 fs0a2Or+Lt6UxSUOjSoubtfcWvaY6cOrj/vDZE03Ucp9bwQ5eTcNJQKzHeQN+tNtPuDzj
	 EkscV8pp5oliWogK0KjbfNj6pfK9EaUeTMl7QgAOvgsf2VegN8kJTc5ZwZhGUOV2RLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=cooperlees.com;
	spf=pass smtp.mailfrom=cooperlees.com;
	dkim=pass header.d=cooperlees-com.20260707.gappssmtp.com header.i=@cooperlees-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TTfhf+rG;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39519606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 04:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39519606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cooperlees.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cooperlees.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cooperlees-com.20260707.gappssmtp.com header.i=@cooperlees-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TTfhf+rG
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71d96a19c28so2925454eaf.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 20:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cooperlees-com.20260707.gappssmtp.com; s=20260707; t=1798777213; x=1799382013; darn=vger.kernel.org;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UJS5fX6SZQx8ggdArshP8aRPuKBdVtuTunk2T+6YF8U=;
        b=TTfhf+rGx6r44OWAcaj5mTc5Xjq3FPU0JdUAmVnPHpchX9VErWOOQH+dIyvzP4BwFe
         cNxemVKs+cEdwXdvboO62TZUddB3ZwxXhqoYB/+kuwyU1GOeDZ67Fy079XpUUMabhXki
         JMHX/mjjvffAuDyI+CRS249Yfk1MPsAghgYvGjLNbeFI962AD0i+0VLP1N0k1CRetBvq
         xvpg10N/RlcopaLmayABF6buPKc+ct/UmbzAMTDeYkIkMGc1kspVVthpbVE3RQqk+6Ka
         QARaEh8jRBB1AyuaV5sQ0r+ojKrNl3jsmIFV8Qn/t3daVyJ/8gnPyO6qQ6Vb+4D7F9gC
         xmDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798777213; x=1799382013;
        h=to:cc:date:message-id:subject:mime-version
         :content-transfer-encoding:content-type:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UJS5fX6SZQx8ggdArshP8aRPuKBdVtuTunk2T+6YF8U=;
        b=gwc7ItMYFYKjxUWU+ojtmK8hoU906Dt5Y0/AnNobZUI2vkTocGpWrULI262++mrxVI
         6pcNdpe8S57UtQ9UOh/gafAt/WBQKedMYso3PCJ4Ax2pL6qzt+iaOfvfw0pf6UF7UZwU
         lNggPyQEh9S/QS2Ne3GwdIXRyUPQPgItOhGv8tgIgcCj88OY1S9+vEjFIUS9HdB9BFgs
         XiYPgoPXw3Aj1YL/byihPNdb/EMqaRv0MhILdpgp+9UTqnZji3rHDUx8rW+/ke6B/CUz
         mYOQumr11aMpJswK4GMB+dp2eneVnjKTX4VjYelMRG+8apa1fUvGFn3ulEWn1tDxbo+V
         SnNQ==
X-Forwarded-Encrypted: i=1; AL+hErHL3zzU4SndMg+LBLT/na3Vck6uJdjpIrINwt9LON6tbeKg65glwicd3xymt8CCcVS2/t43MZIHxAGvs7E=@vger.kernel.org
X-Gm-Message-State: AB4q+uENfkXaxUg1oqcU4PnYFLO5NUmLJCvS6JbLtK8LTBjtKiIHM0xq
	kYRGg4LfY5UpbGZKwxP5X4ziOEF6DiYHCeZRkQ5BFuewQN26l4HNv/frevxBQyyZCS4=
X-Gm-Gg: AZFdTZdv4i26x3t2/BK2RqollKkZWPNw/FNRH5EZU+0errNjx9sQeM4Qi5rZE7Qerqs
	JBoLvkwRDUX09Di0lnQg27bBNp/zoalV+pwiCBi2hPBnZXPlHYMZQvPCs7ZfHHgMh03gig1DeSF
	wRHTlhOIk6xTvmS3KzOyRVJVzfhasC1Fmfd4idKRRQLkP48k/lGanBjsEZLJUOvq+k5EAtf1OSa
	RRVqEUFS/eeCIR4bG51qIgS0Egl+6fgLSUQogmSwrh6OFoPJ1H6cPpMw89KDeaCXdgLZ6t2ui80
	I/zdgogT2/GEwObZq4gUbQrAXBUGPYG5EU+LqXKLoJnG17cB/k9EZRHICXCx1n1eoqIYnXKS4K8
	rCyvCIbIcOXLl0T2o1XjBo+JOlTysST2jL+Luv0HJV7IWdEH6qaLgV60DmhD823hXrferY0FasV
	GbMGMiPPlR8zTxSTRlp6p2y1v5874V4q/fVyBcdV76wKr4lSZWWmj4GP3RkEU06b42ErmDSs9md
	DUvUC3nlGInjbmiHU/hGb9DW7PmGaiXcBoD7DsfQkRBhn+BPj9kB9ep5B9MRSvCFdZN5qYMaFY/
	0/yB+cxsWaYcknLKMXjN5qby7g0en4i+oTOOI7IzC+L8jsOTheQU9AR2BQnw/6Gag+B/4iKl3tN
	U1XQuOqN9ozJSLC2daqzwwcgmWXtiqXP25GDwPT1ZN1k+b5UN4ZtjSAmWqA==
X-Received: by 2002:a05:6820:c746:b0:732:7e75:95c8 with SMTP id 006d021491bc7-73ac7ca3946mr16175419eaf.72.1798777213039;
        Thu, 31 Dec 2026 20:20:13 -0800 (PST)
Received: from smtpclient.apple ([2600:1702:7310:20e1:8de9:22c6:6315:23b1])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6735cd73sm30496579eaf.5.2026.12.31.20.20.09
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 31 Dec 2026 20:20:11 -0800 (PST)
From: Cooper Lees <me@cooperlees.com>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [RFC net-next v3 00/15] net: introduce ipxlat stateless IPv4/IPv6
 translation
Message-Id: <1005DBBD-F3BE-4025-8700-3C3D367A627B@cooperlees.com>
Date: Thu, 31 Dec 2026 22:19:59 -0600
Cc: XavierHsinyuan@outlook.com,
 antonio@mandelbit.com,
 bgalvani@redhat.com,
 coreteam@netfilter.org,
 davem@davemloft.net,
 david@hardeman.nu,
 dsahern@kernel.org,
 dxld@darkboxed.org,
 edumazet@kernel.org,
 fw@strlen.de,
 horms@kernel.org,
 idosch@nvidia.com,
 ipv6@lists.monostack.org,
 jool-list@nic.mx,
 kuba@kernel.org,
 linux-kernel@vger.kernel.org,
 lorenzo@google.com,
 maze@google.com,
 netdev@vger.kernel.org,
 netfilter-devel@vger.kernel.org,
 pabeni@redhat.com,
 pablo@netfilter.org,
 phil@nwl.cc,
 toke@kernel.org,
 willemb@google.com,
 ydahhrk@gmail.com
To: ralf@mandelbit.com
X-Mailer: Apple Mail (2.3901.300.60.1.1)

In reply to:
https://lore.kernel.org/netdev/cover.1796635693.git.ralf@mandelbit.com/

Hi Ralf,

Thanks for this work. I run stateful NAT64 on two home routers with =
Jool,
  built through DKMS for every kernel, and would very much like to =
replace it
  with something in-tree. An nf_tables object fits well: the rest of the
  router's NAT and firewall already lives there.

I tested v3 (applied to a16891a6c2f7, with the ipxlat branches of =
libnftnl
  and nftables) in VMs only, not yet on real routers.

nft_ipxlat.sh passes completely (23/23) on a kernel with KASAN and
  PROVE_LOCKING, with no reports in dmesg.

I then tested a PLAT whose public IPv4 address is dynamic, which the =
guide
  does not cover. The EAM maps an internal IPv6 address to an internal =
IPv4
  address, and ordinary IPv4 masquerade does the rest:

      table inet nat {
          chain postrouting {
              type nat hook postrouting priority srcnat; policy accept;
              ip6 daddr 64:ff9b::/96 snat ip6 to fd00:64::64
              ip saddr 10.0.0.0/8 oifname { "wan0", "wan1" } masquerade
          }
      }
      table inet nat64 {
          ipxlat home {
              pref64 64:ff9b::/96
              eam 10.64.64.64/32 : fd00:64::64/128
          }
          chain out {
              type filter hook postrouting priority srcnat + 10; policy =
accept;
              ip6 daddr 64:ff9b::/96 ipxlat name "home" drop
          }
          chain in {
              type filter hook prerouting priority dstnat + 10; policy =
accept;
              ip daddr 10.64.64.64 ipxlat name "home"
          }
      }

This worked for everything I tried, behind a drop-by-default stateful
  forward chain:

   - TCP, UDP and ping, with checksummed 20 MB transfers
   - connections from the router itself, which my Jool setup cannot do
   - traceroute, fragmented UDP and ICMP, and a smaller path MTU
   - zero-checksum UDP replies
   - new flows after the WAN address changed, and after moving to a =
second WAN
   - about 65k concurrent UDP flows to one server port, after which new =
flows
     were dropped, as expected with one internal address

  One thing that may deserve a line in the guide: with the pref64 route =
on the
  uplink device, as in the PLAT example, the route disappears when that =
link
  goes down, and NAT64 stays broken after failing over to another =
uplink. A
  route on a device that stays up avoids it.

Single-stream TCP over veth in a 4 vCPU VM, median of three 2 second =
runs in Gbit/s (non-debug kernel, conntrack active in all cases):

                                           offloads on   offloads off
      routed IPv6                   42.5             10.2
      NAT44 masquerade      53.1             10.4
      ipxlat (above)                27.2              6.4
      Jool 4.1.15                    31.9              6.3

These are rough numbers from a shared machine, but ipxlat is in the same
  range as Jool even with a NAT stage in each family.

Test scripts, raw logs and steps to reproduce are here:
- https://github.com/cooperlees/ipxlat-nat64-tests

I would like to help this get merged. Would any of these be useful, and =
is
  anyone already working on them?

   - JSON support, tests and man page text for the object in nftables
   - a selftest and guide example for the dynamic address setup above
   - retesting v4 when it is out

For the netfilter maintainers: is an nf_tables object that takes the =
packet
  and continues it in the other family an acceptable direction? That =
seems to
  be the main open question, and I am happy to test alternatives.

Later on, and not for this series, it would be nice if the common =
stateful
  case were closer to a single masquerade-like statement.

  The tests and this report were prepared with the help of an AI =
assistant
  (Claude Code).

  Thanks,
  Cooper=
