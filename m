Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711523;
	b=yoiWHdZeZUX99dy2qEEAS3mFj/wQlg/wlJ0j4Lp3i8wP+Qip7UkukEGTo0f5cbW/R5wD
	 /XNuAa3Uh8M9kYItVeCo8JVfdg5jzz10J19LaquX3VwBdYlHdo55WJ9oJwnqrv7zgxrfv
	 wiDNxYSuqKioS/pJLlhPQoJhKnaP1gUGR65tk1xXZC2zQR2y/6hQTPyQr8eQ3QtXlvp6s
	 6G/Tbd66QEbR82U09O2Wv1Wtqd4RVOeEGqJxThFk+kV+RTRL320E4zhm+MvJJt/n2bFhc
	 OAKmwfYxk+a99muzXq3a1Z1hkoie1yUXjTGdyOh8U5hxkYrz/RRh5eSt9yhloNjbVfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EMSXgJAPoQU5LUN1Pu2iVFy+O/bM96icgUo5syQW3tA=;
	b=kHYVNTxNqkQ/B2HKjJlpDOefiw8DBggBhpz3dA8KLeyMGygI0WjDNDj5Q/1X/jrZD9m+
	 i6lDRofO11HIZOmCu0+cmA7WnoSvlFEQlB2I7gDpJE+dX5id8LP4BbHDSqIgIODd+Drk2
	 OZ8fAxETJ1Dua0cMMKeP2ZRjtxQFdckXwBTfrM/mUIEYLqjY+Yvu7XZhgrLUEWuBGzAwa
	 WgMleKDHE9LVtYLNNkPkrG0qOXNK/vLSsbmE2kMIRUrZs42fBv34LqelHczKIKfkS0AgY
	 id5PEeoje6Sy4VxfhZLzBZWsfL/DdZI/xJz9unKY6/fsGXJymW+J299Hj93lMCgKdyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJriKKdD;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75214606A338
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75214606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJriKKdD
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cde5a7d7849so214970a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711523; x=1797316323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EMSXgJAPoQU5LUN1Pu2iVFy+O/bM96icgUo5syQW3tA=;
        b=hJriKKdDRgquiMNq9ox523ZeHtyKT46OT+2xUMR5rX4xGZWREyz06fpsi49CVf99ao
         LiJqXV72TGfPnn9NtxlRYhAIioAPzMEnP3kPMeLTzwZZm5TifLc2OyJAf80+00/CE16Z
         HaQxRyLAioOV8yFbKG4ki4nSY0qv0xPhWuEXE4COTNYsaT/Q5bv7ZkkaBT+FMfI84Ngf
         U3WsDMHWiDKw37kB7azDazMKErrz9ZMrH+hI++VdBuzgTQxedo/USOunKlL807onqjlG
         8zjTJDX2McDPIHNeeBCHDbAvDkbvmNyogOIeB6U1fjxMtuoS4skDmYMHecWMiDntKP+c
         U+0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711523; x=1797316323;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EMSXgJAPoQU5LUN1Pu2iVFy+O/bM96icgUo5syQW3tA=;
        b=2g15OhJ1/Je9u1VPCg4Q4KPTByU9or+UK+Ch8uhBhzk+b5JPhtTpUHIOxOp/zJQnuZ
         V3jbcYIGbz+dDVcuJ8fQCN6/1F1LSEGWRt6/5yBmZDOzJRerTheEN7KbQ+YR7dPA7mE4
         vHMlzmTbwXfYvXSWP7Ecou3VR/3VrvNYZNgiDDBBdGmH2NWWp2xRgR61hJRlSZPbPXUL
         dS7OglxRSdgotUY64FZwhGSvSOFLe6/jY/6HiyzqviF/h7FLkMNriXIJF69amuZDe6x4
         z7mMBBoFElDq54Lhj6B+RrjwxUf5VTeaSbSVp27kmANVn3KcNJB8jlRfUWpxvqnSmWWX
         feBg==
X-Forwarded-Encrypted: i=1; AL+hErH6W045gjgqm5XQyACq37/cll/tjHILa9GodHH7k6ea+8DddU49gev7jKqtaRyEW44KrbGIjHe/powvCpw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDA9bSTFoyqLJG5xyQamip3it4uBfY3o4ymVHdIF4dH7W26o2v
	PD4e7qZKomyiCTGWYX81ng/sf0Z95J1xOukYK5WZ+eztnR6lk7GqzoJV
X-Gm-Gg: AZFdTZdoYotxGxKjAowzDFni/qmwzeZ4b6eG2OMnAOFQvFPoLH+FwZe7kJU8K3QS7+2
	2AsvvazoKaUWCXZ1HDrS5ixFGKpWXPPiX7B3tABhAvfsNhnXohngarA86s3mU5c4E5Waje8fZQf
	HrP7Mt5i1HKh7dGwHCCCOe9PdabckmwFbIsCWo9kJNZH3m2woVr8JiSkWYMYTtQgXwWLTG3i0Ts
	LvkG+kal9C1gQ54KTIBzQE+lY2kg4oVVV3KyQQSoLTXEkLRL1hPUnl4xgHYcHbiFG8G5pd/44aU
	6e2Ud7NMuealLJ2kH6lntYU701iOgLy3CKv1uoBXbfWB7gHpZdpIFEi4k8srp2iWupYccXEDqAr
	jGB2bnzvo72d/ssZBbzMyU/y9OHuyLd3gVcfzyOjm0w6EwqHP1LuPyygKR9I3Fw7mQDUTRUafJD
	Egq5mS8mq8etx13WhQD+gibcFF+KJ/7cDQxqfatOUo4QYzfjbGlNu1VOGq3GhKBDDCH61X9vOtu
	qgOrqYQM6mt5sppNCHcu15T3la1n8iqTqmO/y3B5C2EPSvhnb1ZzsmWroqU/m2G1TTYbsogsXJX
	KGX5QAbcg2ypEUEvVULWwc+fTxiIGFCxEt06gk2a7rxVUmHNsAsyCvlWMMTKsR2hr0Tu
X-Received: by 2002:a17:90a:d607:b0:3b4:1220:36fa with SMTP id 98e67ed59e1d1-3b5e0567aa6mr12517765a91.5.1796711522733;
        Mon, 07 Dec 2026 22:32:02 -0800 (PST)
Received: from G7XWH7K1F3.bytedance.net ([139.177.225.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bcfca7dsm2585574a91.1.2026.12.07.22.31.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 22:32:01 -0800 (PST)
From: Zhao Li <enderaoelyther@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Mat Martineau <martineau@kernel.org>,
	Gustavo Padovan <gustavo@padovan.org>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] Bluetooth: L2CAP: keep queued frame and ERTM state consistent
Date: Tue,  8 Dec 2026 14:31:38 +0800
Message-ID: <20261208063141.40033-1-enderaoelyther@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Keep queued L2CAP frames and the ERTM transmit state consistent through
segmentation, transmission and retries.

The first patch snapshots the FCS setting before segmenting an SDU and
uses that per-frame setting when reserving space, recording metadata
and sending or resending a frame. The second and third update the
queued frame and the channel in the ERTM send and resend paths only
once the frame has been cloned or copied, and the second also removes
the appended FCS when cloning fails. Patch 2 builds on patch 1 and
should be applied after it; patch 3 also applies on its own.

Zhao Li (3):
  Bluetooth: L2CAP: preserve queued frame FCS format
  Bluetooth: L2CAP: keep ERTM state when cloning a frame fails
  Bluetooth: L2CAP: keep ERTM state when resending a frame fails

 net/bluetooth/l2cap_core.c | 60 +++++++++++++++++++++-----------------
 1 file changed, 33 insertions(+), 27 deletions(-)


base-commit: da3cc02587c629420603df4395179ec82955c941
-- 
2.56.1

