Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974556;
	b=GHyGRtQgr8NCAU6pDnRrSKMaV6EEyKCT8uNzZFRDPYtMdeVOS/al4q7UGxZrqwPtmQ/+
	 sAgzWXAjGh2YHmF8GtIc56zy2f3CNFSE6wB44Wam7cu+X7Lq3qfmL+adXurNBreKKFx33
	 +MT9L9E89QiRoEdeMkEcsecnspF30LvQioHH8r/k9+HIYT/ZsNQ/hM9uOlv/W8rEYwIOh
	 poGpSueuf3Y1v/4CPecVXgM25BIeh5M5sV/r3CQ6HVlLXmIfcIx490aG2XlvWyBhWsQwj
	 5NEomzCSDmHmsVCIxL+yEEc7QHg3C2oA12kNTlz2Ge4n+1tQZxzot1izJYkbpU51nAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OapiMPu/xyYFAwhl+Y/+t/L/Z/dGIcTqfMhOXMqMGl4=;
	b=PRqU76dUOi00rwh21UOPuQ+aBULUBp0uk5Db8tRh6u6pD1XNMaEYn+dJ1nWl3e+BAtLO
	 DChwbWCmoj3hV6NDGlldcPuIveKhaKinHpCiMmFXEy7POZ+TdktZJAoIuBao2yVjx2xOt
	 ZL3VE0xbxb1mhMv2KlZAchC8aU5xsLANRwC3kBBSoZ8W0HQ59VU5YAu9ul5WCe8uajtU/
	 EfTq86GvZbbi9lex6K5wkg5D20HGKUm3Rm0FmZKrLD+OTK/CiAS95fepVhRv8WKamFjap
	 B4ixACbgKnIltXklg7/4pjTm8m5hSlCVn3qQCuRIbYIro7UgcAKh4I6qqpdgGo9qA/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L+82QnM6;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBD6606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCBD6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L+82QnM6
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so1796435a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:22:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797974554; x=1798579354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OapiMPu/xyYFAwhl+Y/+t/L/Z/dGIcTqfMhOXMqMGl4=;
        b=L+82QnM664DlgibpaJipHpxO97UBAEq2wjF5brfcIFUMXfwRHNwy6v041Fv4+hwpPw
         E/pxmEBAYMfTeJjHTlazh8A/JTa+0RIjwvimh6pKRJyphISRWifp0mJWRv39+onypzNq
         Qt9POzWw+UzHOGdNQ7uChzERjKoHjCPBKI/gv5ODa/7O+spszyVULkepYmwtIHfFDTq8
         lPH3xfH7T2MsFfhvepyYx12tKQkO1a+MzuTtW8QHi+U2B/eCBkiTCDVCW+s29AVC7540
         yB7utiuikCaX7GrLHwu/i0kgWzhcVtY+rrbie1f38DPT+A+Oor0zb+UW88e3UVKzEcOb
         3OIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974554; x=1798579354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OapiMPu/xyYFAwhl+Y/+t/L/Z/dGIcTqfMhOXMqMGl4=;
        b=T49YjLafhFAXxewwk/LrI+ZpwFT/SGJIVUWJiY/ou5RKX/UIdwrY7liai7nQqJtDz1
         Wy8RnrHJb1yOY3MFSBK4UAprBclrrlFhk32Vvf3rI5+hNyeWwOIMPS09G+hU73FQauCb
         Jd6poammiibHgPASm+AGd7MnJzWqw2Ms1n8HEXhLsTPZV3UkfEgDFBCrRP3LR762V1gF
         toImTBZnK2TjhqwU8vjjaynYx4YtNIENttl25vio0emXcdLrz4B5eoGsK/PglgwsUSNP
         54Xv9L8KXZL7QVM5sLeZlv1PtB/0pHKYUxqLysg30saNt4fB/fzOCjPjuYeLalDjaC1I
         ntgQ==
X-Forwarded-Encrypted: i=1; AL+hErFHF5KPRoyqs9w/Rf6zjcviWiM8DF1XNcu6gLrYAqCQgrmb2xjY4ewgO0TTUtgLtIgrxZf2GGJnzHaXIS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeTYNASDSbv6GsqzMfTfDcyn6OUQhKudFLqrNm6WvGlnFq93Rv
	/xNUyiUC09jpQzQAOysFKR+lYiCBoFCEhtGMze2v0b9133KgH/OmVTlyNgh1w7YMlQ==
X-Gm-Gg: AZFdTZfty75daZyNKFtNkvtvbxtnz9mkygCP5JJ7IfueUACjQjHFGWer5NcrnrLKmSf
	5A9T0Z9HtXVTPvLJDNUqUrOoajmK/GPFCoSZhXhf81HtscebFzRNrXmeV1t8SA8BmM4SEnw8mtY
	0iR0Ud/bQV++WSLybCZ70Hd4/xX2xh0u1iQexbGTaU4RMm2kS09rc9bzKdRDthVhN1Penjd15Zi
	9BbfSsV8RFpFXINJYLv/uP0q6cWnQ5F/UzoJsi1KESRqAda5iEio7dC68ps02y8MGAhtHyCdgJZ
	M+dPtoTs2i2x7vebYN21NmZHtSBx4XL8bm7nybugePTTPuOY4jUqqf2ycfIIuMafZVqiumnP7vC
	rCbt1TXtDcyw/aysGrqJkOPAjlgic5/FLqqvFvPOKEOfr9cpWRVBLZp1E87Vu82g1DVYmjZHH0R
	b1w/RvBEiv4AqusWC82Zb9W9p7rAGJ8p0yKWrfihNUWlnq3vfa84AAOKbXIk/hGuq3jZMdKfLU/
	CQLerWIMPD+b4LQiZNRHoJ3YQODOIgT7qKSPgAJuRyrUxwFz85QysEumHM/F9f2J3f5dKSKmp6/
	iS9fTyf4bucoG2/Vg1JYPo0tGsiMJXQBCb43cuyz4fmt/FbkJ8hH3/bId3U59p+S/5kXa6fLLj2
	KJir6/sogjQQGIqWqKnq4TupaALP1PWzz3jb6x2kCrncr1IekGM6ZyT0VUJBnLEFhGOqK23aeft
	iZ+6ZfQDCImXTa9EGNi5jB0NY102u+3fePWl7nmqSpa/kYomoAEu6KU4PjV9kOgUkNSJmq3L+xJ
	TYXiUSD11v6iPpYmeYOis/Clot7TtprPYob8z51fglrc7Gsz59IDPoPtuLccT1LuZb4VCyIV7dB
	2D9GoBEUoeIK09W6acSxo82U7GTMKfI=
X-Received: by 2002:a05:6402:2750:b0:6bb:2a86:1a37 with SMTP id 4fb4d7f45d1cf-6d2ff8cc233mr2286749a12.31.1797974553890;
        Tue, 22 Dec 2026 13:22:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2c935e5a7sm1006646a12.18.2026.12.22.13.22.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:22:32 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: jjohnson@kernel.org
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	fmaurer@disroot.org,
	baochen.qiang@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	praneesh.p@oss.qualcomm.com,
	kvalo@kernel.org,
	usama.anjum@arm.com,
	john@phrozen.org,
	sriram.ramachandran@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	karthikeyan.periyasamy@oss.qualcomm.com,
	rosenp@gmail.com,
	yaojiale02@163.com,
	quic_mpubbise@quicinc.com,
	quic_pradeepc@quicinc.com,
	quic_murugana@quicinc.com,
	quic_msinada@quicinc.com,
	aaradhana.sahu@oss.qualcomm.com,
	aishwarya.r@oss.qualcomm.com,
	slakkavalli@datto.com,
	quic_cjhuang@quicinc.com,
	quic_bselvara@quicinc.com,
	quic_rgnanase@quicinc.com,
	sven@narfation.org,
	lkp@intel.com,
	harshitha.prem@oss.qualcomm.com,
	harsh.bijlani@oss.qualcomm.com,
	quic_rdeuri@quicinc.com,
	quic_mkenna@quicinc.com,
	quic_jouni@quicinc.com,
	gaole.zhang@oss.qualcomm.com
Subject: Re: [PATCH ath-next v2 00/15] wifi: ath11k/ath12k: reset and teardown fixes
Date: Tue, 22 Dec 2026 22:22:30 +0100
Message-ID: <20261222212230.1376522-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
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

On Sat, 19 Dec 2026 06:59:41 +0100, Julius Bairaktaris wrote:
> OpenWrt's 7.3 kernel: 14 runs of a second firmware assert sent 0 to
> 20000 ms into the mac80211 restart for a first one, a plain assert, a
> debugfs hw-restart, and three hw-restarts with an AP taken down during
> the restart. After each, ath11k reported both radios recovered, with

Parts of this are wrong. The delays are loop turns, not milliseconds, and
my script fired too early whenever it repeated a delay. According to the
log of the 14 runs, the second crash came

- during the mac80211 restart in 5 runs, 11, 17, 36, 116 and 385 ms after
  ath11k requested it
- before that request in 1 run
- not at all in 8 runs, which had a single crash

In two of the three runs with an AP taken down, only the other radio was
restarted and reported as recovered. In the one that took the 5 GHz AP
down, that AP did not beacon again once it was up. It does the same after
a plain down and up, without a firmware restart.

No run ended in a reboot or a kernel warning.

Julius
