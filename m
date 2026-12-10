Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796885364;
	b=PyLgj5dNd0rUE4C99IpsfF24t8yBsbcOdeHwLdKvEOAdKU1y0O/eihOkiDkTi1hlhiZz
	 KIcYgYT7vjkQOMUpGIF6qIUkYPr5uz9mxeylUJnT+H1pvHCV0X6htEZWpt9utRkO+BjrF
	 ZL4etNNpgjJYkN5fDn0Hrmpgm00uwS6Ld90vFGc+R8DTbgmMNDU5DVq2vaV0MU5vx1aMf
	 9bsnoRV0xKctMeGbJwPcay/bG7LUfB4V8N3G36aakJTJj8RZ82GCmJV/OcKfYuqb1hkT3
	 s1w7sH5XXzLO29cdB8V8+felBA3xWST8GtgIoudCZgHkkJa45w/Yp+MDMLhRGstKp4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Gpwz8qqO1BYVqwXplQ9m48UwOJ70UxkWVEVCX8vwngY=;
	b=b39bE/n6QuEh8jdafmXf94Zbt+BUQdi97bpTe1+9KLYKZAR91eLymAqr6hEibs2lEYz2
	 tm8c86UNsrvH7WyovNTwRYoG6tKK+4Qf1JYDKqllbO/Szzc7lL2bqTwltpYU7GiLS+hFt
	 pyDEA3p5nM/h3X0K35z3Xq3el1nYAogmugPGIU6GIylmvkTkiW1/OrKCjHWuF46N59VNy
	 38F2xmtw/ueGKou9FwsLbY9FBBk1yNEZz1kGBo5IVHYOx8rWQuetHUJbO9ymg2qem3k2l
	 /m4kZmV0z8z07ty/PZotSbXIg6U9YLhZAw80Q3P3Vlnx/UX+7UQgGsZTgIjOUFQ0ivw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nagashi.ma;
	spf=pass smtp.mailfrom=nagashi.ma;
	dkim=pass header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=CTxfQ9dv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F115E606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F115E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nagashi.ma
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nagashi.ma
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nagashi.ma header.i=@nagashi.ma header.a=rsa-sha256 header.s=ggle-ngsma header.b=CTxfQ9dv
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so3202064a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:49:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796885362; cv=none;
        d=google.com; s=arc-20260327;
        b=s9tIuwzozcvtcEQGn1ATBzIJ35F1p6oodCEYbvuCZlSGI//iJFHLEnP+zqPLqwPwf0
         7JYcklW3WPF+XkcSSq7q0CRMkZevYLqbznvSGe3Mnx9oOBV7Utmabn/KWdvxyNlHY7no
         XO7aUJ3JVJCXToXxFoomW8JiAoWTopfERLCEHygwv+1pBoeIVu54L72UzaGYnp1aIE2H
         ThRcfxjDjQdVzUaVzz28u+Y6FmRfoK7/Zqb3k2PyXI+iv1tSxWUOUw2jqjlFU8rpJeAx
         uk1ZdkYMISPMVn24wqnYItqDfhaDPyP0VCWITA3Zqbn+bYervlDnnDDiGca9/h7nzOxP
         dYKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Gpwz8qqO1BYVqwXplQ9m48UwOJ70UxkWVEVCX8vwngY=;
        fh=BTzoNWKpiZ58i+YSSiqS580C9N11AzXrb9Hf5QDH1m4=;
        b=Fl2Kv+p8+nc1gaOpupS1VvCdqXhK0hz8/beMlAx6+vWIMGCabX3AwwmsFy/eh/oTSP
         ZOCwu2HxZgqUYuarVdseF01+wZ3gsspNONYyIYU0ozRHHpANRtWMx2GCIFQfE1kZvu3K
         liQOAMA3TohCQ/etFqO+y50eL0yOgrqLCFElciPnk0ug2uw/lP2laMCaBYZl8+1S4D1l
         JFQQ9wM/KWxBULQhmzZO1VjSxAASjI90O1pMxXMRi1rSRf5CJAqpMfkS9WFmqAKoNZ7j
         jN+YGjCVSQ4XIDWuPQ8OmnKk71C/0XVSX6GXXB2sIVaWBTRgl1K3iDRKsgnBOh6zTTsy
         dFsQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nagashi.ma; s=ggle-ngsma; t=1796885362; x=1797490162; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gpwz8qqO1BYVqwXplQ9m48UwOJ70UxkWVEVCX8vwngY=;
        b=CTxfQ9dv43WwzqtDW/AXnN/eXunL28JzzfYO21bcbzZFGzA5tMczS3Pwoxv0Hdy+gH
         aNouCD+Q1rbL4BoeOuJyp94/5tyxfPMyelwSFVrRxVF2MEtN+GlibxhsNFf9PQFyPFBE
         mHbaPzpTJ/c7IKXFeJuMYFzHF/nA9m5M6U+SJVfmQNuDMp4oVRp+7nb/Qqe73r1r0kVR
         U+knpxHbx+Q64YE9w7jV6ZVUngy0zhA8X7aCObfOa2p+/w6WjTxQzlOHBOFKjIpypGze
         0EuLdn2Jum6AWJkKF84lfCA0YtbsX78qPiHz+8gxucqrHa3hBs8zTex2IGp54mxbSZlc
         rfog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885362; x=1797490162;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gpwz8qqO1BYVqwXplQ9m48UwOJ70UxkWVEVCX8vwngY=;
        b=TPfjnxtc+Ytd0WAffXKlaqZieQVvV+XD9BpnT3Jj9JUXCtBBJTxxFt1Ub5hVlfeyOZ
         XbB/uEkXzJTbSXuX+mZ8t4vxa0H8Uh9iDligZpdoGvwyiqcHSgiFxHy3KdShlgGAMo7m
         PAJYvwf/Jq5uL7bdd3u2fICmichFsSLSqkeEe2QV7yg2gwTofj9bfpFaFgJQi3GPrqez
         MsVPj2fnUnzIbrv47MzBuwD1b/wasq1NbofJr/Vf93/0IwjPUDC7K+kgacRSUa9a/CFu
         TSPwEBBUgrCNnACKKy4hJHXTtUCjaJb2rSYIf30V5FcZEZeYZrSZegioaZ2ghp3Fafaq
         r9mQ==
X-Forwarded-Encrypted: i=1; AL+hErEgEhxWoIVM6fLU88UmJVkyd1Fg1eej1DVJmST7m9FBqHaQ3UIrJxDIMmYlUH8ClvCoV24qdyTwsIDXSlY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYWRj/a+n9BSPChWKPJO0ORpIDjFWgOlX6Kjt4DBR1WvWwtL/e
	neNnb+NZCapbSCy9fKo2W7U7EXRIErMZASo1Vb6qGwXzW/0FwPor+PVd4AJdDEEtygfNo7hpvSs
	gvizUTC13fmm4PQeSfixzjFqtoZwKpugGBx9o3jfz
X-Gm-Gg: AZFdTZfa8zCyshRqy8of1hNqQp7TzuhhVhSzQ7HKsMYmlJ7KvtdChcwZy1avY9NEB4g
	fqTXRTttq6sD5Drr5B+gD43f7tuironFn2g1pkhO/H7Z1cCCaDc97dLkMG8cq2r3BB7cvym4QVw
	5X5w9aflXIvfBfA2tAfCGWESeAsLWRsrVD64l0hwe/P8Yk9z7S/mj5yFnHgApBAfXxoWkZkNnyn
	G+D8/8cXtyy4YsmARLz0oQuUEAsYGX+DD9YHWRjq4k+aYcO6d1YeYI9UDDHQSV4t8KiSFJiA6Ei
	ROlSMnl++mEIBk532pNNJLMlPTkOD6TdnTaB0AV787Gmk7dhRCXsh6aDrN2AJ2XmF/nU5cWDSqx
	GrkCzXocEUfzRH3j+Pyxvau1fPNRUKPO1VKdo/caTFVy/9L9didFP19ulgMt6FamZbDn9zXEQis
	2Rb5HKFlUQP4duMIhYuPHaTCfLPUrKcWIbfeJ+RpfkdWxpqt50UT3eGV0jkFWTfCOt0QIk30doZ
	PE=
X-Received: by 2002:a05:6402:2788:b0:6bb:db98:d973 with SMTP id
 4fb4d7f45d1cf-6be65e16e77mr3303822a12.22.1796885362343; Wed, 09 Dec 2026
 22:49:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-ath10k-series-v1-send-v2-0-839018ad2a94@nagashi.ma>
In-Reply-To: <20261209-ath10k-series-v1-send-v2-0-839018ad2a94@nagashi.ma>
From: "Nagashima, Shunsuke" <shunsuke@nagashi.ma>
Date: Thu, 10 Dec 2026 15:48:54 +0900
X-Gm-Features: Aa3M54q0cRUKWqdnLXaUVLRB23b513BojLrkzyx_rokIf29WbFiC2qQKLIqPHWo
Message-ID: <CACB3TCJDp1N9ZV20go_2LpJmmJ9FHbGRgAPw-kixC3GrpCY6nQ@mail.gmail.com>
Subject: Re: [PATCH ath-next v2 0/2] wifi: ath10k: WCN3990 station fixes for
 failed connections
To: Jeff Johnson <jjohnson@kernel.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, ath10k@lists.infradead.org, 
	linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	James Prestwood <prestwoj@gmail.com>, "Conn O'Griofa" <connogriofa@gmail.com>, 
	Tawheed Makhdoomi <_@tawheed.cc>, Michael Auer <mick@yoxcu.de>, Fabricio Akio <fabricioakio@gmail.com>, 
	Orel Fichman <orelmz@gmail.com>
Content-Type: text/plain; charset="UTF-8"

In the cover letter I wrote:
> v2 has not run on a device: it is rebased on current ath-next and only
> build-tested.

v2 has now run on a comma four (10 December). I saw no regression.
The run did not reach patch 1's path, and it does not show patch 2's
effect on the ~20 s hold. Details below.

Setup:
- Kernel: vamOS LD-7.2 (7.2.0-vamos-7626c37), that is Linux v7.2
  (8d3ae59288f1) plus the 29 patches in vamOS's kernel/patches. Three
  of them touch ath10k: the MAC address, in-order rx A-MSDU and
  SET_KEY wait patches named in the cover letter. On top, backported
  to 7.2: ath-next 0517d60096ee, then v2 1/2 and 2/2, all three
  without fuzz. CONFIG_ATH10K_DEBUG and CONFIG_ATH10K_DEBUGFS on,
  debug_mask 0x12. v1 1/3 (PMF peer flag) is not in it.
- For comparison, the released LD-7.2 kernel the same day: the same
  base and patches, without 0517d60096ee, v2 and the debug options.
- comma four (SDM845, WCN3990 hw1.0) with its own board data and its
  own wlanmdsp (WLAN.HL.2.0.c10-00459), and the stock hw1.0
  firmware-5.bin. Where noted, the same file with mfp-support (md5sum
  7218bcced78fedb354472ea6c6510539), loaded by unbind/bind.
- AP: WPA3 only (SAE, MFP required), 5 GHz (channel 44 when checked
  earlier that day). The WPA2 runs used a WPA2-PSK network.
- The v2 boot started with country JP. After the first unbind/bind the
  global country was 98 ("iw reg set JP" did not change it). On the
  released kernel that morning, WPA2 throughput was 239-256 Mbit/s
  both with JP and with 98.

Results on v2:
- Reconnect loop (connect, ping, disconnect), time for "nmcli con up"
  to return: SAE 100 of 100, mean 4644 ms (1890-10420); WPA2 50 of
  50, mean 1917 ms (750-4570).
- Wrong SAE password (time until "nmcli con up" failed), and link
  taken down for 1 s during authentication (time of the next
  connect). One run each, v2 vs the released kernel:
    stock firmware-5.bin:  25.82 vs 25.93 s;  6.12 vs 6.23 s
    with mfp-support:      25.60 vs 25.37 s;  4.85 vs 4.85 s
- WARNING, call trace, "firmware crashed", hw restart and invalid
  msdu_id: all 0 after the loop. WARNING, call trace and "firmware
  crashed" were also 0 at the earlier checks (after boot, after the
  wrong-password and link-down runs).
- 0517d60096ee: in all 180 disassociations, a "set param 45" (TXBF)
  line came before WMI_VDEV_DOWN. One disconnect traced by hand: set
  param 45 value 0x0, vdev down, vdev stop.
- Patch 2: "down (never up)" was logged 10 times, with no "firmware
  crashed" in the boot.
- Patch 1: "skip down (not up)" was logged 0 times. That path runs
  only when mac80211 replays the station state on a hardware restart
  with a connection attempt pending. No restart happened.

What this does not show: the ~20 s Auth hold that patch 2 targets did
not appear on this AP, on either kernel. The runs above set a cloned
MAC, so NetworkManager re-creates the vdev on each connect; they are a
regression check only. A test that keeps the vdev (connect,
disconnect, start a reconnect, stop it after 6 s, then reconnect at
once and time it) gave few valid runs, because the attempt meant to
fail often connected: 3 of 8 on v2 (2.26-2.29 s) and 1 of 8 on the
released kernel (2.31 s), none with a hold. On v2 "down (never up)"
did not increase during this test. So I have no before/after numbers
for patch 2 yet.

I worked this out with Claude (AI), and AI helped me write the English.
I did the device tests myself.

Thanks,
Shunsuke Nagashima
