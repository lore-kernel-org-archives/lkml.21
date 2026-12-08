Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735863;
	b=aXT3OcowXM+JwgwSgVvq4kR8EoOYq44iPMA5OoJ25WQzoVmDf8ECwpcOmrfTHiD0XsBy
	 QchcvW/AUiPBCykj4N8kyQGkPKLHQre09Y0O+G5REQubf+7xXGS/Bv5H5WyYjJ6//etRL
	 Ot2OWIvVMhOmVWRpPQd6/Oh2FxUMStvZ75MKCWYugDxtVtmUZOGjKDLOxfKoHp2MJYM5x
	 2bccXJaI4QA/A4x5GrBtclgxqaaNT2+TRAncQSaSJDn3hSkDeHkvZbJdHSi+EFKPZnrtP
	 6v0v+RUnUgt//C8307MJOuMpyoE9J/1c/KzkcS7RpBeeRTqno/1DoATVMXO3uX/8/tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735863;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-MBO-RS-META:X-MBO-RS-ID;
	bh=62mMXitzN3/5JDmFsr9kGiW8EZD82DOLX+vLQbxkEQo=;
	b=fhbmTZ9q2MroYdccrB5m1CUTjhI4dZUt5EMg80Vcub54UcnHcFhlQFGEjwESMaIT++JN
	 QswJxc/OY2qJGTojNMj0AWRdv6Um+xnCof4Yo0WTP0HmMNjZonNWuJtzgTiPCrTB2PkSN
	 4QO/KqluIEsPLRfwpjHUZzxs7rPfInc96yE0C8qUDa2hnmapME/tcqUW2UYgLKh8E1QKi
	 I4wXRHW61dfkBxWJPHFLwAPBYpQM0BX8jso2pOQcarTxdQ104IRODciECHFGvQXkeN5Zl
	 kS23RsnNM+faokmMAPZ9Wq5//gJ6m6GDn4XZ0iv0Yw2SPsh9Esg04RYSbqFrGnbhpUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=bzI64MP2;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2AF3606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2AF3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=bzI64MP2
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jkKJg139YzKp21;
	Tue, 08 Dec 2026 14:17:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796735859;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=62mMXitzN3/5JDmFsr9kGiW8EZD82DOLX+vLQbxkEQo=;
	b=bzI64MP2DfswARgb1fMPRziDQ6St9aAyIa6l6gMzj26ONCsblTVIORi7MgPrm/Hhj0cKha
	aWPFEvUkAWgNyXm3Tx3Vmp64S56wbK/hfMSCkmNCALHLILDEqi0Qhy8/dVCigRjW1RbxGT
	UrZBPAJsUFlUGyOSrkPc8k5bkHcFFWsH54ztLwVlR9rPqP8cHWSHhS45JdPPDISILEOr8i
	XfbBPqEdeZbMaJgqByVsVsn4Tmc6cFR8C5XLUU6+8i49HCptibezsy1rfHU8impwChEHzI
	lUWqK7aO6lA0iyed8emPwfA43KFVsrNEd51JYfqnlCSYfC8tduG3LE1VNOwAmg==
From: Alexander Warth <alexander.warth@mailbox.org>
To: Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org
Cc: "H. Peter Anvin" <hpa@zytor.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	John Stultz <jstultz@google.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Ruka Yoshida <p5cn97m7@s.okayama-u.ac.jp>,
	NvD Ss <nvd210@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] x86/tsc: Require a deviating refined calibration to be reproduced
Date: Tue,  8 Dec 2026 14:17:09 +0100
Message-ID: <20261208131709.463938-1-alexander.warth@mailbox.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208082825.2965621-1-alexander.warth@mailbox.org>
References: <20261208082825.2965621-1-alexander.warth@mailbox.org>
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
X-MBO-RS-META: 6djnzzxs7ijt6as8yfp1hk41ue1a6o5m
X-MBO-RS-ID: 9cdab679f220205c31c

On Tue, 8 Dec 2026, Alexander Warth wrote:
> On the affected machine the first sample after a warm reboot is
> discarded and the second one is installed. The TSC stays the
> clocksource.

That is not true for every warm reboot, and the notes of v2 should
have said so. The kernel logs of all warm reboots of my machine with
this change applied (non-debug configs; v7.2.6 to v7.3.6 with the
version of 19 September, which differs from v1 only in one code
comment, and v7.3.7 and v7.3.8 with v2) show:

  12 of 13: the refined calibration is installed at ~2.35s, one
            window later than the first sample, and the TSC stays
            the clocksource. The two v2 boots log the discarded
            first sample (3202.679 and 3202.715 MHz).

   1 of 13: the first sample is installed at 1.32s (3199.999 MHz,
            correct). The step comes after that and lands in a
            watchdog interval, 1.28s later:

    clocksource: Marking clocksource tsc unstable due to frequency skew
    clocksource: Watchdog                    hpet interval:        502726114ns
    clocksource: Clocksource                  tsc interval:        503606132ns

            That is 880us in 0.503s, the same step as in the
            changelog, and the TSC ends up unstable.

This is the second case from the changelog ("in a watchdog interval it
marks the TSC unstable. Only the former is addressed here"), which the
v1 notes showed on a v7.3-rc3 kernel with x86_debug.config. I dropped
it from the v2 notes by mistake. So on this machine the change keeps
the TSC in 12 of 13 warm reboots, not in all of them.

Alexander
