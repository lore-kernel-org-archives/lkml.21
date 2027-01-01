Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.78.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798805510;
	b=vqBP4IqgNoeWR+8iVLPMTSMaIGI+owdrmf5isKVldCrlVuHV1/QKbjDMFeagj3ku7Umt
	 5X4G1cW8y8gR/YVZHbSQymLi7d3+QVYP3BjQt/hCfXUJ4JApTeReABokIoPuLwxoBYThZ
	 FEqW+Ge/au4nQDW066w6x8SM4cqskCetE3CPz2Xe7mA6gzZWTmpAr6wLzr7Y8ZcniMfr5
	 skPZ1Gtkn7hO5kxfLYfXonqecF8soP11E7AOST/JJb5gIUTr/uGcIC/4XqzVlnpei9DhV
	 2XrxzUPNuqdOqzvL//OG9GTP2ccd0rRWFx2o6/YlkF4edoQRrUzAE3qinj6FilLJiUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798805510;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=/JICvKOFxwvsxHtWrmcdxTujOKA1j1rB8k4P07G3grQ=;
	b=kr16wfNnS8MlC/x65XRoqYXq0v2+ZJrLyF5VCVByNj6jqZvUexwv8HfkNu4KNSorDiUJ
	 wkKfCQC4TqpdKPHwbDix8NUUM1I2mpFWs75VJEKpxc3Bm7FmexgiougrOIZJn8+BNgBKo
	 D3nsCDhCRaM9qe1F/NGRdA2TwEh88Lk3VeNS33b44gOO9GDW8zoRpRO43BVrfccjIGv4W
	 /v3QxbzFUAhlLhUhRO7+wsAn3qFAhFuoX2CI8KR800eo4gbHK3o7ewGXx+sPxntiKs+CL
	 lzSGrpeCl3T2QSdvRfc2ognhj1enxtjNYxt+yXaLDJnbNVSko1GacH3T/5k/OMNV+RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=macfixer.at;
	spf=pass smtp.mailfrom=macfixer.at;
	dkim=pass header.d=macfixer.at header.i=@macfixer.at header.a=rsa-sha256 header.s=sig1 header.b=ILFGlIMQ;
	arc=none smtp.remote-ip=57.103.78.116
Received: from outbound.st.icloud.com (st-2002d-snip4-3.eps.apple.com [57.103.78.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5853A606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 12:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5853A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=macfixer.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=macfixer.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=macfixer.at header.i=@macfixer.at header.a=rsa-sha256 header.s=sig1 header.b=ILFGlIMQ
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-10-percent-0 (Postfix) with ESMTPS id 97D8E1800168;
	Fri, 01 Jan 2027 12:11:46 +0000 (UTC)
X-ICL-RepId: 01a2d129-c9e6-7921-b1e0-bdc4a15328b7
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=macfixer.at; s=sig1; t=1798805508; x=1830341508; bh=/JICvKOFxwvsxHtWrmcdxTujOKA1j1rB8k4P07G3grQ=; h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme; b=ILFGlIMQODXUqJFXi+zVaBv/KIAdFBzH0zWphG4A7OAXbhgIh31M8BXbyBhpt7At6oArXs+zfS/aNroXtxPZE9tVZHuYBuZv3WqIkNXVBX9wN387Ljwio8ZleI4XfSEAKPO5Lfk9c0dPbLykX5dR5DYiTd9NoO+mo2T9jPTyBvgphisXIqp+jOBojW3Dq5xFNyvb9wYm48HgWBntBZREESugzvupsOKlj1U75iWLOe+H2rdwzCPmKHG6hk2LjGZM9kbPT3I0zEQIdLRwRTUw8Fo2kdbb0/ZA7JOUt1eJ5SOMItLDECGvPICfjnG99YiarL27iT3ndiGzKiAooDr9WQ==
mail-alias-created-date: 1649092896769
Received: from heidi-MacBook.telekom.ip (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-10-percent-0 (Postfix) with ESMTPSA id 0A0D4180020A;
	Fri, 01 Jan 2027 12:11:44 +0000 (UTC)
From: Michael Kobler <office@macfixer.at>
To: Armin Wolf <W_Armin@gmx.de>
Cc: rafael@kernel.org,
	Len Brown <lenb@kernel.org>,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] ACPI: SBSHC: Fix stalled battery updates on MacBook4,1
Date: Fri,  1 Jan 2027 13:11:41 +0100
Message-ID: <20270101121141.48406-1-office@macfixer.at>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226131418.12050-1-office@macfixer.at>
References: <20261226131418.12050-1-office@macfixer.at>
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
X-Proofpoint-GUID: 2pi4xw4VBRPuBNZpGL01VNNC1S6futnC
X-Authority-Info-Out: v=2.4 cv=aev0Dhot c=1 sm=1 tr=0 ts=6b379803
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=YY_-XKmoFe4A:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22 a=yaxh6YJ_awPas7vOTcGR:22
 a=8LzPSA9oDpZ29W11igkA:9 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA0OCBTYWx0ZWRfX3x/heppn2oc9
 Zixf4of2no0sQCscyMPNXrSC426WPfiicbTkLCq2ZheKx8ky8uboQks09vZjq2TQZgHxT7Gisvr
 PdNUKf2HkMpl34Q6dmFK31bl6KE584YUKCpUs5nJJXTETOSRQSlMM+kZmTY2T3OFbwSI1k+pWYz
 L3I9Z9XcFjgOhRUW74aidgT38XiSNigv6lPkL6wNZxCu34mLnsDTxJD050VOrs3vvb5HF16qxhz
 0Ok7MGgi4bNS8T/2AYvJDOmXJpPcSUwP5XmFng49+roEGbICYHZp/TE+1zaHf8WpGqZ6VjKtlpL
 3xBU3I6YNyfCN08MnHTmE6FEsSloOodnvQhfbZFasvYtd8vK1F0MnRMvm4QcJk=
X-Proofpoint-ORIG-GUID: 2pi4xw4VBRPuBNZpGL01VNNC1S6futnC
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA0OCBTYWx0ZWRfX9U4cplQK0c4A
 u73ym22ZhgUR6tQPPVLPwdUD4K2YBZ8FCxxGGIJN9kNcdBYXixGpjkJxjEttslfoIJMhobjYUBW
 RMUmcYxDNHYqiBwLStYter+oZdCQsU0=
X-JNJ: AAAAAAAB7i01t12x0Z+La5h+t12UbOp7r6ClPgOPeu/tUOa1EUE4NsY3zLhVQ4CZfoFaNF
 zq8IYC7tfOmLOOjzYt/0holYU/9a/S/8FocNhGcovH0oU0KYVeLjFFA6oCs+XA3GiCffCw
 oqs+jr+gCQ6sRSWZN03+lYz1XdrciqwwsK1a86GgPhpbGvjEYzJRmMGfsr7dm+daclf7fS
 WveG7ijUAvPaIEnv1XS8UqQbJa9ATSJytCgQo/Ia9Deqai1EHiyJ4oZVmHRX5rQlsHKN7M
 o5wFF2o4NRyRXGPGaQMmoy9M9P8IzeuVMGl6wXmuHLgzd7AEE3LwcsaefEnB2oHxGsNrq6
 T+lyIKuoWrn5/FAplVoiC7TpRZHD6gw3iBxXeREOnzIGmxIa4D73n9EaoImEdw5A4mvMRS
 S3qq26ouQyuRN0hLoJNyMkVpaIHpmlgjS4XuihNQYbrwYo+K5ZIpjcG+sUmpAaWVuMlNXi
 Jvzg5a7SbTuveERdh1voDaxldfZWhrBAMv6CXRTcsg7bYxg3mII4Io2CQT3i74GuQ0nzVj
 oXwYJixlfb81LnKTSX1nVsGvpRx/zO56qaT2G3Ir9xkc1mnYNlISt7oq4PurpNIcXYMEXU
 DLZB56MmOnVP/xqPgmxiSEt5Pu/es3tNk4p8XbD3N3lgH8MT/+/B7Wtzj5948pqDnuuGOm
 cvrb2HEF9Y23EOOSucSbYnQ3xE4FNaTJXzMCHPEw14j/DegaKAItsso+omkiecsYZtmVUT
 0fS19idjaGXrLYGQQgu2K30LOF8qpqJMbdLdZOHzbYrGXVsKBjDjoEgF1Bvb5hryzk9YPp
 Wq2UxlIkNi+T1sWGGOPzxLh6y07VsjRUmD60KIsnq6gJIut04lLduGbe+9k6zsNZaDnNk/
 Axd30cLes31EEqxq038OEQJ84ZWWFc+Ck/l2KEws1MDPH3Gcu/5nKYdeB6rtM88CAncE3F
 jnf4RAR7d674B1TYs6l1lnnfnZ+QnjjlmLPKOPGExdtuO+k2Ih69gXv1NCTTzoSApyDdUb
 Vm2442z1gk3+fUNyQCt/172wiDNtFom4baWG+EChj11vAfDskcn4dGX4zSUlAz7UyMn0Wh
 vwYyLJ82OpQrIVovSgGd6nSet1Yx8McgHX61oQ1yHN2lytcI2EPxZ0JRUBTkweCW87p01A
 FHcUdA5Zk5ATapb6yNGxmVemcG33DVaa532L0mGHG2fojRH62Lxy8Ihr5Cjy/OZBA/adl+
 vF5Z76ws3s6iK2Skm4hPYTE=

Hi Armin,

(Sent again as plain text, because the mailing lists rejected my first
copy. Sorry for the duplicate.)

> Please check if replacing smb_hc_write(hc, ACPI_SMB_STATUS, status.raw)
> with smb_hc_write(hc, ACPI_SMB_STATUS, 0x00) inside smbus_alarm() fixes
> the issue.

It does. Thank you!

I tested this today on the MacBook4,1 (kernel 7.0.0-56) with a module
that can switch between both values at runtime. It also has my patch 1,
so that the old value can be measured without blocked workers. Idle, 8
seconds for each step, in this order:

  value  charger    SMB_STS  alarms  EC GPEs
  0x80   plugged    0xc0     1265    36760
  0x80   unplugged  0xc0     1272    36606
  0x80   plugged    0xc0     1272    36449
  0x00   plugged    0x80     0       0
  0x00   unplugged  0x80     0       0
  0x00   plugged    0x80     0       0

The loop stopped as soon as I switched to 0x00. After that, each charger
change raised only one or two alarms.

I also tested the 7.0 driver without my patches, with only the write
changed to 0x00. It was idle as well (0 alarms and 0 GPEs in 10
seconds), alarms still arrived when I plugged and unplugged the charger,
and no kec_query worker was blocked.

One more detail: when I booted on battery, the machine was quiet even
with the old value. The loop seems to start with the first real alarm,
for example a charger change, because ALARM then stays set.

So I would drop both of my patches and send a v2 with only your change.
smbus_alarm() would still take hc->lock in EC query context, but with
only a few alarms that did not cause any problem here. If you would
still like to have patch 1 as well, please tell me.

Is it OK for you if I add this tag to v2?

  Suggested-by: Armin Wolf <W_Armin@gmx.de>

As before, an AI assistant (Claude) helped me with the test, the
analysis and this mail.

Thanks,
Michael
