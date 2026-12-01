Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104972;
	b=GLhBZbcyKhKqwrlEdA3isdFi8jOUwcxtEetimLmHF7FqWqK41zpXxf4M7bJ4ZpPdrlB5
	 G0Q0cKS8KNe58zG2drUfr6rMqKwGneoMNF1cVOIbne5ByEWWH7MmDXU30ajgUGVLEprpU
	 NBUd0cMm8UX+crR/uEHLOkCnc1nKjuahpH1alEXL/hi7pXDhqV5PDTHM+UomkcOSwfY3s
	 CirHnyuB1ehFX9Ii0/go9uXL1Ppye/tt+VmG9KsaalH6mdXnzd7FiY9R7snrPbefyIJ04
	 ZUdc+opIVTCm7ww6C7gyGbP12aMUGcMLuSmGHKBZGQeeag72xEyVRJ9uD1irG6IRliw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104972;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GYIrSBFp8uuJLrPKggopFUWP6VJoSYTx4trURMINqxo=;
	b=KZ8fRPHX2vohTxzsV1x3aWjPzIQFMgdwyJC15HwE1omVdH9gkKXjrGYJr6B8u4uK0eE/
	 zvolESWX3pS0fRQN9OrceOlds7vg1bmJA3PCW7rl8hacWNWkT6jxxti1DsdxJ5qjPIxrW
	 StH99sQPHSn35AQZ9APZYc/g7jU07Yg8ZJSFg34lDEABH88DLS8P0jTy1fe9zgNM4QcUO
	 TgaLYPKnUsnX+/K17yUaPJ8ui2lWhYL2DhTFgeOoPtc6Yy3AXeJaoJ6tVpRIo+F+RjzH+
	 BUsrb3/ygJtB0Z6vUhMsYBbOTxtU/c8H39tSlk4pV/AwdlboztbCqp7d1vMUn3KLGQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=araI9p3g;
	arc=none smtp.remote-ip=91.218.175.194
Received: from mta0.migadu.com (out-194.mta0.migadu.com [91.218.175.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30758606A335
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 06:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30758606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=araI9p3g
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sq8SgrsbH/rGQBUT0JqPe4KcsoG9HqSKvf+j7yapZso=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796104969; v=1; x=1796709769;
 b=araI9p3g1Yyc09im/WVdHG3EtNwsj3WgrBC5PqDFrMyXW0btYDaQ+wGwFD412qpRvQ1go+/T
 dQxb7v0j0uun6R5Bb/xmPCm5yxAha8gBYmdLE83m0IluXrms92vOZU9A1L/D3KqfnXDgi0LEY4n
 +2ASrTfTnPVkOICKdUkXRnL8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2aeb8e1e8c4dab65;
	Tue, 01 Dec 2026 06:02:49 +0000
X-Mizu-Trace-ID: 2aeb8e1e8c4dab65
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Ahmet Zeren <niko3x@proton.me>
Cc: Ping-Ke Shih <pkshih@realtek.com>,
	linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Martin <martin@rfdeck.de>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT rtw-next v3 1/2] wifi: rtw88: use the rate, bandwidth and GI of injected frames
Date: Tue,  1 Dec 2026 07:02:47 +0100
Message-ID: <179610495595.388673.1196096326230618192.rtw88-v3-reply-1@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130-b4-rtw88-inject-v3-1-d79a5bd7f7b5@proton.me>
References: <20261130-b4-rtw88-inject-v3-0-d79a5bd7f7b5@proton.me> <20261130-b4-rtw88-inject-v3-1-d79a5bd7f7b5@proton.me>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Ahmet,

Thanks for the update. One comment below.

On November 30, 2026 11:35:57 PM GMT+03:00, Ahmet Zeren
<niko3x@proton.me> wrote:

[ ... ]
> +	if (rate->flags & IEEE80211_TX_RC_80_MHZ_WIDTH)
> +		pkt_info->bw = RTW_CHANNEL_WIDTH_80;
> +	else if (rate->flags & IEEE80211_TX_RC_40_MHZ_WIDTH)
> +		pkt_info->bw = RTW_CHANNEL_WIDTH_40;
> +	else
> +		pkt_info->bw = RTW_CHANNEL_WIDTH_20;

As far as I can see, the mac80211 parser already accepts VHT MCS9 at
20 MHz with one stream. It checks the VHT map, which advertises MCS9
without specifying widths. That combination is invalid in 802.11ac.

Before this patch rtw88 ignored the requested rate. It would now
program that combination as a fixed rate. This seems to be a
preexisting issue that is only now made reachable in rtw88, so I think
the parser check belongs in a separate mac80211 patch. I am fine with
whoever sends it.

Best regards,
Luka Gejak
