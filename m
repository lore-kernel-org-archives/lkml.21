Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069872;
	b=1g4FGKJ//LZeSFUV0LR8wWFtmTV+kvL2YTKiEpKG/oq3sMruJbJPe6kwDiGrsbYCL3HR
	 2tuotScaYIKCMjchRo0AVzZEwXlWno7rdoCgfuBrH+8557QfWr9sVs7aZlrqhaKzGij4o
	 G+DfXwuz0vymweX40W8/Ol+PuxACMjwsSc68dirD1M1V6VShPU34W22viOcoadckKKCye
	 Vh1xcPdDKaRCP5s7uofqj3FgS+QN7TrO76UKaylsSej3OkYBCE16zNQWvLMeT53Pfeg+e
	 OBZIbMVUsDjfLsNNIPZrpyGLCCRNZFn3bpeuS3QunUiD0yiWDggRVuR/KSD2TxmBBGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References;
	bh=FvBWc7FmaEgXRFU1uOPzwOE0eM1vJmTDl12BRuTFg2c=;
	b=gZ37kWKBvp/R6WcYeZJQWOS7Cnbp8BHlTYLmAmKwjwZKVxytMxH/AxSF5U8w1HvbieHC
	 kA64q/lZXAKJ94yWPN2F8RInhJH1E4QfhT1hcvTc68PuycpdRfSN0c2stKufEv0ndQbXJ
	 FtCwgxIUZVCNKVH4YSI/a/j8fvp2nMeTFeKa8p20bfNq4vIGieGois7tf9sswFvLbUT8x
	 3+0X+qpQ0CvG9p2z2lfz1qIGNrGb9USvNMb8b+I3ZCZSqYwKPNv/70ap2JU53KeOOF20L
	 seG8orGqUBaecCWOhC4ytXKQGxYX4Ywc+WWpFMFJrHNxWRb6+nxnLEWvXR17b3SFb7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RgwTpwMR;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24DD606A330
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:04:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C24DD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RgwTpwMR
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f07a960666so16546095ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:04:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069871; x=1797674671; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FvBWc7FmaEgXRFU1uOPzwOE0eM1vJmTDl12BRuTFg2c=;
        b=RgwTpwMRcM9jsR96uXcCkK/URuVARFqfRp0aZNOQVGk1rexrwaDtRAgx+eB2j13c3T
         oSdvqlar8HEh3c/BHSC5uK4TNZ6Wxs5Eb5hgSLmgU6J6qmymHHJ1aJYbi4vXLFUctVL0
         dngU9kactxSrY9Lczi3OVwYWpaUderJexAT7FCxQphIEICd0EXQxCkuJ0RctfiOpBEs0
         YNNjRbDg0VQ1N/DH+Vh9GaQJSqVerLYYagk+8uV+nyXw+psOF5UMyRiz7r0ffFUSU3j1
         LhKCdM0UFdz8/ng3YAUesrQ1b2fRmfot+xyHB4S6GKve19q9+AlKCq+ieuNTcEXj49k1
         mEGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069871; x=1797674671;
        h=references:in-reply-to:message-id:date:subject:cc:to:from
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FvBWc7FmaEgXRFU1uOPzwOE0eM1vJmTDl12BRuTFg2c=;
        b=1Y4XAInpV/l+75jDnq58RwiTjoPk1aH+TrdP0gJSYiW3lMS3vruV+0Ks+iUyZ+mSd3
         sROBSH8dLxj8He1PrnOYLmh2TwCdp3z0/gkAfpWcpxVcL8Z2nS47uk/gMVrya67T40g7
         RZhmOWHEjlF1GQVV3rEdWkkOvkdRHfAFnNEISTHyG+dN59K3U+2A9AILf3EzxSg014Ue
         w2SxNYUm7G4Bsi7eojLG5Fsr+ikqDYH5nEhgEPHTWdQydgi5k4rpHT2k6zsr6/SnpNFM
         m6eRrmuvm6QhnEMr3SgKa4Po7zeNrtQvVRrepQOeaD5qGNG9XPqXT/XHaBtF1S4liuXP
         qqag==
X-Forwarded-Encrypted: i=1; AL+hErFoZrLjuH4TegmaoenW/B5qOoR4Mg1Iu9Z8okNcexb9YExsRRBLYldWrBKdAz5GuOLhVOvu7ls3IUFnAYA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsDqreHHMTc3kVxacG3d+lnXdR+yEFdRqUBkV19Fv134oKN+jD
	Uk4tihQkHye4pfxRAp6HbLnbC6i6/Euh76OPKmUkr8V7CrQXZrigmayo
X-Gm-Gg: AZFdTZftn0a5XyubYh74AFnYgeEtSxZKx62nmIAmc+hlOSaxo5058LbLnONIA5Sc+zh
	P1UBujKpCR0AsOuiCwQBsps/McsAgbE8L+NdS0m1h1Ay/rEQAIMpIBNyDDAl7YLHoR/IcG4U5ps
	7y1lAQ+9NAjrMAEm3f1RaZ3hqsxjRi7JDqatkKTEtdOMaDsAEoT7IffCGb0vw6r3Lqc+Q9OgTh+
	+H4B29t6zPmLvMzjr+EeQ58n34Lbq4FlKthYCPphmtE4Xx3z5Rmdp384/LsLwylNv06nnZY1dlR
	unPrZKDn1u3hazxptpWQAxlNSuRiqt3kw4nwuWSY3zyiwZyXVzGDLKC1M2UYaDinG97gZyQyvtu
	FVWq9EI7fBTcmLzYqqrGObSKx614JP8Lwt2u+78KPPzn296ccM5hMnBxio8cCxTjqeJo/gjJuSY
	nwPV1xBamUe+L4/bMCKZh0ycOFQ68ETnXTi3zXqhoKhfNbYLDKMbRj0oNN2qwbjLq5vtMiAA/fv
	ihDPVJXuDy/xdpCah5mfObiTEkn6HG0N7N4T6F6rE/EURSPggvSh1Lds6m+eMQCI52JoyjRh3Wr
	d0zeU6Pqvqa3A9iRn8eu1lFScpZAdOLUEKWmsG5x/CZwgLucto8E
X-Received: by 2002:a17:902:ec84:b0:2ef:f46a:e223 with SMTP id d9443c01a7336-2f4a92b6301mr4148055ad.34.1797069871084;
        Sat, 12 Dec 2026 02:04:31 -0800 (PST)
Received: from [127.0.1.1] ([43.224.245.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d61598sm117185ad.6.2026.12.12.02.04.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:04:30 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: base64
From: zhidao su (Xiaomi) <soolaugust@gmail.com>
To: vincent.guittot@linaro.org
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org, void@manifault.com, arighi@nvidia.com, changwoo@igalia.com, sched-ext@lists.linux.dev, qyousef@layalina.io, christian.loehle@arm.com, pierre.gondois@arm.com, sshegde@linux.ibm.com, kayracizmeci@gmail.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 12/20 v4] sched/fair: Optimize push task mechanism for fair
Date: Sat, 12 Dec 2026 18:04:21 +0800
Message-Id: <179706986197.2893341.108827878066098104@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
In-Reply-To: <20261211141119.1442608-13-vincent.guittot@linaro.org>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org> <20261211141119.1442608-13-vincent.guittot@linaro.org>

PiAgCW5ld19jcHUgPSBzZWxlY3RfdGFza19ycV9mYWlyKG5leHRfdGFzaywgcHJldl9jcHUsIDAp
Owo+Cj4gIAkvKiBUYXNrIGRvZXNuJ3QgbmVlZCB0byBtaWdyYXRlICovCj4gIAlpZiAobmV3X2Nw
dSA9PSBwcmV2X2NwdSkKPiAgCQlnb3RvIG5vX3B1c2g7Cj4KPiAgCW5ld19ycSA9IGNwdV9ycShu
ZXdfY3B1KTsKPgo+ICAJZGVhY3RpdmF0ZV90YXNrKHJxLCBuZXh0X3Rhc2ssIDApOwo+ICAJc2V0
X3Rhc2tfY3B1KG5leHRfdGFzaywgbmV3X2NwdSk7Cj4gIAlyYXdfc3Bpbl9ycV91bmxvY2socnEp
Owo+IC4uLgo+ICAJcnFfbG9jayhuZXdfcnEsICZyZik7Cj4gIAlXQVJOX09OX09OQ0UodGFza19j
cHUobmV4dF90YXNrKSAhPSBuZXdfY3B1KTsKCnAtPnBpX2xvY2sga2VlcHMgdGhlIGFmZmluaXR5
IG1hc2sgc3RhYmxlIGFjcm9zcyB0aGlzIHdpbmRvdywgYnV0IGl0CmRvZXMgbm90IGNvdmVyIGNw
dV9hY3RpdmUuIEhvdHBsdWcgY2FuIGNsZWFyIGNwdV9hY3RpdmUgYWZ0ZXIKc2VsZWN0X3Rhc2tf
cnFfZmFpcigpIHBpY2tlZCB0aGUgQ1BVLCBhbmQgc2V0X3Rhc2tfY3B1KCkgb25seSB3YXJucyBv
bgohY3B1X29ubGluZSwgc28gX19zZXRfdGFza19jcHUoKSBjb21taXRzIGl0IGFuZCB0aGUgdGFz
ayBpcyBhY3RpdmF0ZWQKb24gYW4gcnEgdGhhdCBzY2hlZF9jcHVfZGVhY3RpdmF0ZSgpIGhhcyBh
bHJlYWR5IGRyYWluZWQgYW5kCmJhbGFuY2VfcHVzaCdlZC4KCkNoZWNrIGNwdV9hY3RpdmUgYmVm
b3JlIGNvbW1pdHRpbmc6CgoJaWYgKHVubGlrZWx5KCFjcHVfYWN0aXZlKG5ld19jcHUpKSkKCQln
b3RvIG5vX3B1c2g7Cgppc19jcHVfYWxsb3dlZCgpIHdvdWxkIGFsc28gZG8sIGJ1dCBpdCBpcyBh
IHN0YXRpYyBpbmxpbmUgaW4gY29yZS5jOwplaXRoZXIgbW92ZSBpdCB0byBzY2hlZC5oIG9yIHVz
ZSB0aGUgY2hlY2sgYWJvdmUuCgpUaGUgY2hlY2sgYWJvdmUgYnVpbGRzIG9uIHRpcC9tYXN0ZXIg
d2l0aCB0aGUgc2VyaWVzIGFwcGxpZWQsIDAKd2FybmluZ3MuIDEwMCBob3RwbHVnIHJvdW5kcyB3
aXRoIDEwMHVzIHNsaWNlcyBvbiA0IHZDUFVzIGRpZCByZWFjaApmYWlyX3B1c2hfdGFzaygpOyBu
byB3YXJuaW5nIHdhcyBoaXQuIENvZGUgYXJndW1lbnQsIG5vdCBhIGNyYXNoCnJlcG9ydC4=
