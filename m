Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.28.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796243279;
	b=oUXX5t9VXe1qeSeWFHiXeEm3wYp9Jaou2Smg/nEilOhClEyhRzgf5n4fOoII+thI7tMe
	 mhs3YwMjWkYg37zxCgdRvKLZ7FX24kbJ8nwP8BhdupiFkzo5cDj9JuFWdXd35wY+W3ZcM
	 FfuYOmj/ptTmz4bE5kxxWXlQ5r2i0CkpZX46DNolqwnoCahRT1t1wsYpPZrJwFPbbDt8U
	 U/i/bKHLHOCy6mR00MSKa88xkE9qdWMlmOCg9dQxaa73v239Q5ssFfUTfMqrDPne/K6id
	 lki4xqw4NVGnNi0N6Kg0YnahGrOau7/ApFE7Ida6/2HZ76SUBse1rVr35jfmRlU+LKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243279;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:Message-ID:From:
	 To:Cc:Subject:References:In-Reply-To:User-Agent:Content-Type:
	 MIME-Version:Content-Disposition:X-Virus-Scanned;
	bh=32yT4wtzsprxLQXz11QXJnLMsUIw6Mch+kKw2Ka2kMo=;
	b=5dnS44g6Sob6/KbhwjiBN5of9KYZvDy/zU+XNbLxIaAVq+nEvB1g3d6hXDrROE54dqL+
	 oIo+luh2uMYqArLjHwhSBYOyo1F+QHOcuqSb17tHTvcdoz2g0KxsT3OENFToxXMw01UhR
	 9bsuZJAzs2Q6ZRL9aWhe+6NxhCBqmL+UD8DKNWHNQ641bk+4bRPsEgzlp3aBFGZDbtma4
	 pczniyyr3v6Wr0hWhyTXJ25x60lnnUtvxzin15lNqIL7Vh7QBm/Pljrr1obIE6t9fc6HZ
	 RuOlpAIT3MfowbnpeCyCzw1jsXSPLF8Z62pV0+lKP0310Kav1OFPUaI3js2a4WCfdLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=rfdeck.de;
	spf=pass smtp.mailfrom=rfdeck.de;
	dkim=pass header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=hTBXezWm;
	arc=none smtp.remote-ip=188.40.28.6
Received: from www226.your-server.de (www226.your-server.de [188.40.28.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6053E606A6A9;
	Wed,  2 Dec 2026 20:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6053E606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rfdeck.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=hTBXezWm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=MIME-Version:Content-Type:In-Reply-To:References:Subject:Cc:
	To:From:Message-ID:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=32yT4wtzsprxLQXz11QXJnLMsUIw6Mch+kKw2Ka2kMo=; b=hTBXez
	WmLOcDY+XxSomEFUVGs+bWnCIVfysPjr/6WUyjizeE++W91tCBKkjt6wjRyqr9fbCgwG0MMweNquk
	U7u/XkQ3Q6q6HsDvU1bEEwW61KbfRuGecdXuVfBv7BrCkhGHT4SHY26D9EO28zLsiPwSDZqsdKY85
	1uEywJr+VdSQtwHSIN5TUFGYsj/B2aabotyGlHyH7x4yVABQIDrXYm+9NQhjxx5xkyvQ7pRnDfCbA
	8MBcjVsx4PQ6dPC997KhCtpFqwwpMSccsFDTPmXzgWH6oeYE6q9QrIzb2PMeEficvDG2yphZs1JC+
	6/dL6UuW3AgttXXn9xepTM+Bqs/A==;
Received: from sslproxy05.your-server.de ([78.46.172.2])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xYqvf-000BpC-0D;
	Wed, 02 Dec 2026 21:27:51 +0100
Received: from [192.168.0.34] (helo=mail.your-server.de)
	by sslproxy05.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xYqve-0009IA-23;
	Wed, 02 Dec 2026 21:27:50 +0100
Date: Wed, 02 Dec 2026 21:27:50 +0100
Message-ID: <20261202212750.Horde.Y9AXbHEnXePXJuB4_DIASOE@mail.your-server.de>
From: martin@rfdeck.de
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ahmet Zeren <niko3x@proton.me>, Ping-Ke Shih <pkshih@realtek.com>,
 linux-wireless@vger.kernel.org, Bitterblue Smith <rtl8821cerfe2@gmail.com>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT rtw-next v3 2/2] wifi: rtw88: honour the retry count
 and NO_ACK of injected frames
References: <20261130-b4-rtw88-inject-v3-0-d79a5bd7f7b5@proton.me>
 <20261130-b4-rtw88-inject-v3-2-d79a5bd7f7b5@proton.me>
 <179610495596.388673.17226481768635307690.rtw88-v3-reply-2@linux.dev>
 <d7YfQC1QaUx2bBXEMuyjSm5n_nXLotvsVgnM3lEOntwQX5NWu3ud6RuyfWXkNkCwl1c8d0Pf0KLSAhoi4hOEI5EK5viJT2-D6fjEV_CGh20=@proton.me>
 <179614018754.510251.407796548731926771.rtw88-v3-patch-2-ccx@linux.dev>
 <20261201200157.Horde.pys6lNB6v7JanBQ-2MHPLkc@mail.your-server.de>
 <-RKOZlishhO6gG57mhaFLSgPTjmn_0O7YttBfVOiUO97-bH5BXEztFwPYHGXXhJsSEMaPomUhd00yt_5eO2IRgkd0ama4DWb5dNo8DiW2oc=@proton.me>
 <179621860550.102138.11851901145907170904.rtw88-v3-monitor-followup@linux.dev>
 <20261202200421.Horde.qgST9rORkW577-FQM0YuRZU@mail.your-server.de>
In-Reply-To: <20261202200421.Horde.qgST9rORkW577-FQM0YuRZU@mail.your-server.de>
User-Agent: Horde Application Framework 5
Content-Type: text/plain; charset=utf-8; format=flowed; DelSp=Yes
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Disposition: inline
X-Virus-Scanned: Clear (ClamAV 1.4.6/28199/Wed Dec  2 07:27:10 2026)

martin@rfdeck.de wrote:
> rtw_ips_pwr_up() does call rtw_set_channel() after rtw_core_start(), so
> doing the same in rtw_ops_start() looks like the simplest fix. I'll try
> that on both adapters and report back.

That fixes it. With only this change in rtw88_core (stock 7.0.0-43
otherwise):

	mutex_lock(&rtwdev->mutex);
	ret = rtw_core_start(rtwdev);
+	if (!ret && hw->conf.chandef.chan)
+		rtw_set_channel(rtwdev);
	mutex_unlock(&rtwdev->mutex);

the second setup on the same frequency now works on both adapters:
the RTL8814AU receives (1125 beacons in 30 s, 0 without the change)
and both inject again (50 of 50 frames at the receiver, 0 before). A
second setup on 5200 behaves the same. The drv_config masks are
unchanged, still without 0x40 after the second start, so the fix
comes from the call in rtw_ops_start(). The RFE pinmux, REG_CCK_CHECK
and REG_LED_CFG values after the second setup now match the first. No
warnings in dmesg.

Ping-Ke, would you take a patch like this for rtw88, or would you
rather handle it in mac80211's ieee80211_hw_conf_init()? I can send
it as a proper patch if that helps.

Martin

