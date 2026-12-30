Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.244.194.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627703;
	b=t3R5EM5hEuBDQUIzXEliry7EAiyYRwe+3Y9WaSk73CrGXluWgbQwVjPQxsyPNwX33mBM
	 0YoMVhCB/c7cGhbXY843+OoMq/pKBNixxwX+EknvotNX66LAFkif06tJj1xbFki9KiAOm
	 U/eTCnVlYSaAc4VzjlkWBvnN58fB/tmMnp6lBYvt2HKh43dk2UKwXCUIFdlmr3MHPG1cM
	 EyiZip9pmWMLpPw1ItEPmeMj1xS+qxFeJnAaXtgbHlW+I2rE/wv/wHp6npHFr0E2mHSyv
	 5qbf238yiUSb/o9H6mTvJyrYUJ/mcUyOX+rZYgoCULp9Isuyk6MEZVBLoZq4Awj5YKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627703;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-PPP-Message-ID:
	 X-Rspamd-Queue-Id:X-Rspamd-Server:X-Rspamd-Action:X-NC-CID;
	bh=8P1J7AG90ZVsy032cHJSKFXCMjeJp2tkiKag1NKZW9Y=;
	b=B89qhx6+WP0DATfuINAtDp9u4FDi+6et6Nt+sEmq6hRZENXXUgebFYRcRf3mbaoklBhQ
	 toQxF3nQP6PejWykfrroqz1dm7hAcYdZnAHjWgJBSwBecYOc4drggcVcbbVw6L8RiuJw+
	 sDaeSqKTsgyEHkfMfbjv3mJ5rAGvEhLqXOhS9SPHZojn0SU/lf/zyaBomO1lz1xKTMMct
	 yF3UhkdIdXfmVhstJM4dMNardTyL3Uy+6CK0diLE1Cts+UWS80Vt2akyYECzB2eGI8Rcx
	 JMiB58K9SvGHwjcT2BPzJbWTtLiHsWkzDsFSVWf3PI3A8H1eOy+PO+YhNSH4393VGxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phwe.de;
	spf=pass smtp.mailfrom=phwe.de;
	dkim=pass header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=dlagIslQ;
	arc=none smtp.remote-ip=185.244.194.184
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [185.244.194.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A8F606A335;
	Wed, 30 Dec 2026 10:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12A8F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phwe.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phwe.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=phwe.de header.i=@phwe.de header.a=rsa-sha256 header.s=key2 header.b=dlagIslQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=phwe.de; s=key2;
	t=1798627697; bh=8P1J7AG90ZVsy032cHJSKFXCMjeJp2tkiKag1NKZW9Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=dlagIslQlnMc8Jz6oasc/QG5MAKmgjVp38rZ2BcncaKkpmbWrX8oHSijXpHgbj0oG
	 TEE0R4hsh3MhIqYPoYWJk0LIFfcViZ7NhoJy1fYChqM3imbRFbOHWbNFJTJ5lefjGz
	 qnbNdMNSqREHosdvCC8zMSlbKgvynQli4duMLVMCFXHlmihUozNoBfrNIwPUTshFJ/
	 lwMtu5MpuA6PtzCzElmDHLLdT/GxXy6t2Ds6/T0vGwwQVgvSY0WCeS34l2hOskLUDi
	 k1KOQr2dqBiZDnyShmdaX1PbnxUuaMHv9xXGhQGmO0Mp2Z9AiDQkwrX9ynrVynG3C2
	 PUXABD45wDCIQ==
Received: from relay01-mors.netcup.net (localhost [127.0.0.1])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jzmy93P6mz927v;
	Wed, 30 Dec 2026 11:48:17 +0100 (CET)
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by relay01-mors.netcup.net (Postfix) with ESMTPS id 4jzmy92fK8z7xjl;
	Wed, 30 Dec 2026 11:48:17 +0100 (CET)
X-Virus-Scanned: Debian amavis at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe95c.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jzmyB3TQVz8shG;
	Wed, 30 Dec 2026 11:48:18 +0100 (CET)
Received: from mandalore (p5dd25616.dip0.t-ipconnect.de [93.210.86.22])
	by mxe95c.netcup.net (Postfix) with ESMTPSA id CE64A80165;
	Wed, 30 Dec 2026 11:48:17 +0100 (CET)
Authentication-Results: mxe95c;
	spf=pass (sender IP is 93.210.86.22) smtp.mailfrom=kernel@phwe.de smtp.helo=mandalore
Received-SPF: pass (mxe95c: connection is authenticated)
From: Philipp Weber <kernel@phwe.de>
To: Amit Bashan <bsnmyt594@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] soc: qcom: qmi: Don't read beyond the end of a
 message
Date: Wed, 30 Dec 2026 11:48:09 +0100
Message-ID: <20261230104810.549508-1-kernel@phwe.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229230006.521523-1-bsnmyt594@gmail.com>
References: <20261229114547.322819-1-kernel@phwe.de>
 <20261229230006.521523-1-bsnmyt594@gmail.com>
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
X-PPP-Message-ID: <179862769813.2432886.2371908071477080405@mxe95c.netcup.net>
X-Rspamd-Queue-Id: CE64A80165
X-Rspamd-Server: rspamd-worker-8401
X-Rspamd-Action: no action
X-NC-CID: wd5WqTATwU2bEMG8SSaCyI5Ndxora1SAC+j5G3RQ6g==

Hi Amit,

On Wed, 30 Dec 2026 01:00:06 +0200, Amit Bashan wrote:
> If you agree that such cut messages should still be
> decoded, I would send v2 and you could include it in place of patch 2.

I agree, your patch handles this better than my patch 2. As far as I can
see, the downstream fix that you mention also skips an unknown optional TLV
without checking its length against the message.

I tested your patch of 21 December in QEMU with KASAN, with the larger
buffers for pd-mapper and IPA. If a message has an unknown optional TLV that
doesn't fit into the receive buffer, both still answer. With my patch 2 they
don't. If a known TLV is cut at the end of the buffer, KASAN reports an
out-of-bounds read with the old decoder, and your patch rejects the message.

I also compared your patch with the old decoder in userspace, with the
message tables of pdr, ipa, ath10k and uaudio. Every test message that the
old decoder accepts without reading behind the end gives the same result.

> The only other buffer that is too
> small is in samples/qmi, where the longest data response is 7 bytes longer
> than the buffer.

You are right, I missed this one. The old decoder reads past the buffer
there. With the patch applied, the response is rejected.

Bjorn, Konrad, please ignore this version of the series. I will send a v2
with patch 1 unchanged and Amit's patch in place of patch 2.

Thanks,
Philipp
