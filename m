Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600664;
	b=MHi+7WbZq+b3Yr8tgNQkV1VUCSH68sFJ3dNXRH/q/4EQq1MUqENngYA/ymUYuPbQFNkB
	 dZEXl+5OAM+1D7lNIvqLX1Sz0THltcifyRyJogIcpXnGIBsXQrPc2P684QUKj2oAG9dfo
	 ikgtirfC7/51o4kjDAYQvCryFdx4DuMHdtokJp+Z+d3YCqCILPsyB7VpQZDLXnWCqWgD2
	 gDXPEhMvjc5jR4RN0nkhAMitXnHX+IIGBpOx1H8TTs4daX6q6FmWrtFbzojoeP7aJ61n/
	 tzfz0LfTkhwMfC5hLrG8zHiZGvhFv4hyIga0n8s83ECgLUaT+CB/gUIyI0OUmMZgEBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8AgH1b1Zf2jAy6hFcTl8Vl3dJP/0BEH05PqgDIt90CM=;
	b=13KGa0QPuK2p9FCDFFAZw36PyXQNEoym9BA0BXKhTZc+IYZe4m4hXqclIliOyoeCezN3
	 4B3uToZy84LFvVKVRRW6frnnMh1EaLenQAeFuyK07JyCINYbtruI3+7GbeUXQ7SjgS7R+
	 TX+xJWXw1esk5JZEsAT5hrQ9k9Jmm/e1TjwJ44sAOti2zTmlXWxnOkvvR6qfRawm2nEn3
	 FugozVfWnfzVD8HjeIBNEEMgXepushyJnWVkWT9KqHsxxyHY/SH5PMGHvzYqG/7PHJcc3
	 kpReYJe52Chr0AsUvSKqjyzntEGrnh6s+LASk+lFPfkMpGMqdclcEzwth1YxQeGH0fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UrJMOS61;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBB0606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EBB0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UrJMOS61
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3866a784546so3831995eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:44:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796600663; x=1797205463; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8AgH1b1Zf2jAy6hFcTl8Vl3dJP/0BEH05PqgDIt90CM=;
        b=UrJMOS61rjC7hYvOOTivBCHwLeUDlWSkYctSGJCCNi4BxvCyElANdTiM7xELSRCL+P
         IsHqvwqodjk+I0oB/T6XH58yKAcdcrogpbRtgRYZyxxD9ALDKqacXj9kA55nwPl8AigJ
         yFV2lr1p/iJcUxgkbPqYF5PZQPAund7ibmBT6qNgdeyihmGZytdESyK5OKQKsgDJomBA
         Co0TloxJPBxpOiHRfwSJhm77Kdp9NhGXi/UVa87BW9LwiFgwXufqVG6COewbNpQRkAqH
         xZyrSGe3G4AmrVHhHB95gPygoG8U5s+9qBC1gP3ZIiqIHvB4zrldwrTGYUDJjHLfjPka
         NGzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796600663; x=1797205463;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8AgH1b1Zf2jAy6hFcTl8Vl3dJP/0BEH05PqgDIt90CM=;
        b=bqIuO80SEBxa4hW+Lofv9Exml43nmZhcTmzVqm3XobQMtCmkSh4QTOs6JTNUEM5Phc
         zn9qErIHHAgZsrNe8tHR4muEF0jmD69IPXJDSnyqnSutRA0t05JgZ32qbD3ybVusyveG
         H0vzzJTJtBURx1+VWs+Fm691omttsKfN5D3BU5uhEqIJv/la+JLAX5J9/e5ckDtdqRCO
         URI0Ns30x4913CrulSPPrl2fkL4GtSZXENHbY8uPgdHm6oe1LDXUXKMZi+MlRWwgR+aa
         4w0wzcTnL19Hp8Gu3IPbqyTaM28PLOgikmCZ+vdnOtexi/TKFx1ejBSEA8SmvvlE0+Zy
         J+Ew==
X-Forwarded-Encrypted: i=1; AL+hErE0v8vwAg0SF4CaNTDqMB0s1eAZ2SlE/35HTl5Ua/l0+D/viLBFD6fAfsmaEwQzyseSk0PxxkT961T85vg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7wQdALiK27Iq4gSHSAaJUtCwZxQfIqlRjWYPrho+z0qNaIaqV
	lBPjVkxPxDXrVEyFzWVuEEQvkKh15/SATr4/Zt1ANvdFbpliqv0HG3UA
X-Gm-Gg: AZFdTZcxF4zUkKq6cSzXg1kqhhZ6dJ/w1EdRmZILkdvOV5x/Zh36+ayx10U2ikJ8kTn
	FnLyIyQz2lSd0gJBN6TAc48x4naFyP/mWhb14O9+C+P7pHRKnKYs99WeJSyp7rkWlEXrp51lhj4
	6rk5Hwf41LPLu6oQhjtfZEql2GUQeHQJwytXHDzspF3xyaGP8BX9cOWcT1pBhFk7R2E1M7D8qKl
	0ZezDH4MFOHbj/PFxD/DHgtVg3+rlua2ppAp8w//2P0Dwbuw36wRIGKKADColl43eN6JXDYSHWT
	tU6VGNieHO+NFdf/VMN9b2x9D4M2DpHdrmj6oh5571Mu6YHeWe+brdiH2ODWyszxdZhaj6yt29B
	aiSR7ocTF/g1KMFkkQpHaj0f12JrgAxrXykM/LxIkFbQJeb42RlRNJOD3A/E29yP91M/9xSRYzz
	tJjEn3aie8M2Kye04DgN2LV7uAG8Nrqj3kBHeWbX8lF18gMu0FAJ3HcS65/Wl7zL1K5z+wDe9Do
	EfNUE/aiTPmth/e/xjZNibgREAcu1/jgYJW68y1KRCizrAf8jG+HxhWX3vclAITvZufzMsl9aX5
	KcPj0lEK8RbUUlFPZzRN9FFFWYM6DnKe4o/5SKQma+lUyiRiDhoY1hkFa3KlFGIhBLk=
X-Received: by 2002:a05:7300:a225:b0:381:a3bb:f945 with SMTP id 5a478bee46e88-3875210ab65mr9169448eec.22.1796600663060;
        Sun, 06 Dec 2026 15:44:23 -0800 (PST)
Received: from ?IPV6:2620:10d:c085:21e1::1133? ([2620:10d:c090:400::5:1b1b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm32211301eec.16.2026.12.06.15.44.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 15:44:22 -0800 (PST)
Message-ID: <402c304d-341a-4b0c-bd3e-3f94553b4178@gmail.com>
Date: Sun, 6 Dec 2026 15:44:21 -0800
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
Subject: Re: [PATCH net-next 09/11] selftests: drv-net: tc_flower_police: Test
 policing across reconfiguration
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261204000521.3396802-10-mohsin.bashr@gmail.com>
 <179642973473.3146.8383978706124841606@kernel.org>
Content-Language: en-US
From: Mohsin Bashir <mohsin.bashr@gmail.com>
In-Reply-To: <179642973473.3146.8383978706124841606@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 12/4/26 4:15 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 3 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] police_channels() and police_ring_size() in
>    tools/testing/selftests/drivers/net/hw/tc_flower_police.py lack…
> - [Medium] police_ring_size() requests new = cur*2 (or cur//2 if doubling
>    would exceed rx-max).
> - [Medium] selftests: drv-net: premature defer() in
>    police_channels()/police_ring_size()
> - [Low] The attribution tags conflict with the author field.
> 
> --
> 
> selftests: drv-net: tc_flower_police: Test policing across reconfiguration
> 
> This adds tests to tc_flower_police.py that check a flower police rule
> keeps limiting traffic across a channel count change, an RX ring size
> change and a link flap. It also checks that a rule added while the link
> is down takes effect once the link comes back up.
> 
>> Signed-off-by: Jakub Kicinski <kuba@kernel.org>
>> Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
> 
> [Severity: Low]
> Is a Co-developed-by: Jakub Kicinski tag missing here? The Author line
> says Mohsin Bashir, but the first Signed-off-by is Jakub's.
> 
> Documentation/process/submitting-patches.rst says the first SoB entry
> signals primary authorship. It also says co-authors get a
> Co-developed-by: tag immediately followed by their Signed-off-by.
> 
> As written, the trailers make Jakub look like the primary author, but the
> From: line names someone else. The other tc_flower_police commits in the
> series use the same pattern.
> 
>> diff --git a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> index 73162c31bd59a..368882984411a 100755
>> --- a/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
>> +++ b/tools/testing/selftests/drivers/net/hw/tc_flower_police.py
> 
> [ ... ]
> 
>> @@ -495,9 +495,139 @@ def police_delete(cfg):
>>       _check_unpoliced(got, RATE_MBIT, "after delete")
>>   
>>   
>> +def police_channels(cfg):
>> +    """
>> +    Check that a police rule keeps working after the channel count changes.
>> +    """
> 
> [ ... ]
> 
>> +    defer(wait_file, f"/sys/class/net/{cfg.ifname}/carrier",
>> +          lambda x: x.strip() == "1", deadline=30)
>> +    defer(cfg.ethnl.channels_set, ehdr | {"combined-count": cnt})
>> +    try:
>> +        cfg.ethnl.channels_set(ehdr | {"combined-count": new})
>> +    except NlError as ex:
>> +        raise KsftSkipEx(f"Cannot change the channel count to {new}: "
>> +                         f"{ex}") from ex
>> +    wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
>> +              lambda x: x.strip() == "1", deadline=30)
> 
> [Severity: Medium]
> Is the restore deferred too early here? The carrier wait and the
> channels_set() restore are both queued before channels_set(new) has
> succeeded.
> 
> Take a driver that implements get_channels but not set_channels. The
> channels_get() above succeeds. The set then fails with -EOPNOTSUPP
> from ethnl_set_channels_validate(), and the except branch raises
> KsftSkipEx.
> 
> When ksft_run() handles the skip, it flushes the defer queue. The
> restore to the unchanged cnt also goes through
> ethnl_default_set_doit(). There, set_validate() runs before
> ethnl_set_channels() can notice that nothing changed, so the restore
> fails with -EOPNOTSUPP again.
> 
> ksft_flush_defer() catches that NlError, prints a Defer Exception
> traceback and sets KSFT_RESULT = False. The case is reported as a
> skip, but the whole run exits non-zero.
> 
> police_ring_size() has the same problem with rings_set() and
> ethnl_set_rings_validate() when set_ringparam is missing.
> 
> This is reachable on real hardware. enetc, am65-cpsw and ef100 all
> offload flower police and have the get callback without the matching
> set one. On those devices, what the commit message describes as a
> clean skip turns into a failed run.
> 
> Would it work to register both defer() calls only after the
> try/except block, once the new value has actually been applied?
> 
> [Severity: Medium]
> Should police_channels() and police_ring_size() be marked
> @ksft_disruptive?
> 
> After channels_set() or rings_set(), both tests wait up to 30 seconds for
> carrier to come back. They wait again in the deferred restore, so they
> expect the link to drop.
> 
> tools/testing/selftests/drivers/net/README.rst says:
> 
>      All tests which may disconnect NETIF
>      must be annotated with @ksft_disruptive.
> 
> This patch does mark police_link_flap() and police_add_while_down(). With
> DISRUPTIVE=False, these two tests still run. They can drop carrier on the
> interface used to reach the remote, for up to 30 seconds per step.
> 
> If the NIC does not come back, wouldn't both the remote session and the
> deferred restore be lost?
> 
>> +    ksft_eq(cfg.ethnl.channels_get(ehdr)["combined-count"], new,
>> +            "Combined channel count")
>> +    got = _iperf3(cfg, dst, OFFERED_MBIT)
>> +    _check_rate(got, RATE_MBIT, "after channel change")
>> +
>> +
>> +def police_ring_size(cfg):
>> +    """
>> +    Check that a police rule keeps working after the RX ring size changes.
>> +    """
> 
> [ ... ]
> 
>> +    cur = rings["rx"]
>> +    new = cur * 2 if cur * 2 <= rings["rx-max"] else cur // 2
>> +    if not new:
>> +        raise KsftSkipEx("Cannot change the RX ring size")
> 
> [ ... ]
> 
>> +    wait_file(f"/sys/class/net/{cfg.ifname}/carrier",
>> +              lambda x: x.strip() == "1", deadline=30)
>> +    ksft_eq(cfg.ethnl.rings_get(ehdr)["rx"], new, "RX ring size")
> 
> [Severity: Medium]
> Can this exact comparison fail on drivers that round the requested ring
> size instead of rejecting it?
> 
> octeontx2 offloads flower police (FLOW_ACTION_POLICE in otx2_tc.c), and
> otx2_set_ringparam() only allows 16*4^n sizes:
> 
> drivers/net/ethernet/marvell/octeontx2/nic/otx2_ethtool.c:otx2_set_ringparam() {
>      ...
> 	rx_count = Q_COUNT(Q_SIZE(rx_count, 3));
>      ...
> }
> 
> Take a 256 entry ring. Doubling it requests 512, the driver rounds that
> up to 1024, and rings_get() reports 1024. ksft_eq() then fails even
> though the resize and the policing both worked.
> 
> ice_set_ringparam() also rounds silently:
> 
> 	new_rx_cnt = ALIGN(ring->rx_pending, ICE_REQ_DESC_MULTIPLE);
> 
> An E810 ring at its 8160 maximum would request 4080 and read back 4096.
> ice does not offload police today, so this case is not reachable yet.
> 
> Would it be enough to check that the reported size differs from cur, or
> to use the value read back for the later checks?
> 
>> +    got = _iperf3(cfg, dst, OFFERED_MBIT)
>> +    _check_rate(got, RATE_MBIT, "after ring resize")
> 
> [ ... ]
> 


These follow the existing tests. ring_reconfig.py registers the restore 
before the set in channels(), ringparam() and the 2-channel setup, and 
it also requires the exact ring size it set. Similarly, channel and ring 
changes are not marked disruptive in ring_reconfig.py, ntuple.py or 
rss_ctx.py.

The carrier wait is only a safety net, and the tests that take the link 
down are marked.
