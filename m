Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833875;
	b=ZZZCxAho86qcHXk/tSv1yDp+gd0+8a5aqxMi1ky4KLs6IBHshkuw6VRPe3Y6yHG5NekU
	 cfq1JMpH+yrbUUBpBFrx0cF6zRhk1U1bJUFYs6Tz3A8QebRKEqp6gF7xLbfFl8TE0QWTO
	 S1lSPtsrBC6S0cwORJv7CGRjczn6nzUSRHlnAR2GT5TcGhbrCmlSBN+FDmgy8uuO5qLgb
	 lVL1N/NzOnvMf1gkxH4oCmtE6XCzWTzoXqJGBIHmLim9jLx76DXe56e9pUetGdOMMReX/
	 h4f5sr2uByty/HuzEwhCNtGQfVkbHhvDAArr8hbCPIIZ5KgTsiPUeb29S/kf0C2wJXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833875;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Xi2G5cKmxwzZSz50DfmMuOWsEfpvHsV1HYIl0+gWSOc=;
	b=BkZpMHAqE0NFDePbnVFEa47rTfrDFwnnLip/m+6npPmTCkubVDsWvPMVmbjOWa08HlFo
	 itN70TosX7zm03YwKilDqT6gq54LknxWIxlGRRwvFmQKOly1KKHEJh5ZKEluORDiZQoNm
	 OJWkuOnaoJTLPv51VGDIMtsEEvsnAkyaSB5xnq7O9P+33kzgUDJWcrG4uzDCNzJpkh2Z5
	 57kzYpYazO5tc57L8b53os2kcSzvni5CGgz4XJGY+JaPR5pqGvkDblOH5u9hOUGLFgD9v
	 mMq8ffJaz3czk2kmeSLKcpsBS2ymzMV0sVex7oPQKUIwJGRP66+eLdGdhwyy++XpODA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cp2pYFyY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0AC606A339
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cp2pYFyY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CABAC1F00A17;
	Wed,  9 Dec 2026 16:31:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833875;
	bh=Xi2G5cKmxwzZSz50DfmMuOWsEfpvHsV1HYIl0+gWSOc=;
	h=From:To:Cc:Subject:Date;
	b=Cp2pYFyYjRKHakNPqW6DSeJMfO1k5qXNCrpFOu+NUnaZAzl+IrmQOB00laKwnTub8
	 PFwEcgE9PyCkgY2xlw1/S4JRM2CRz8LEihuafHgJmvqSWBGbo2Xy6TWzmPoXOwG4wi
	 pANCcGvLX+1cMYgPvhTfUwVpfagVgy3rdjCWqtUaIJStgKQx+t/5T9jsM6LIgj3aG8
	 jkr6u05zvKczG98nzss0GUtNWqvjHiqAtsAYAXIlwbfEsxXnwM3TdZICl2TYdr5FJM
	 CxZyUw1ph6+MgDTLgSjm4B5dMVsFyLi8ES/ZTV9843hOHLl0BNDiDNQE5c49Zgm+RZ
	 VQ85eH0B1Eszw==
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfauth.phl.internal (Postfix) with ESMTP id 31CE1F4006C;
	Wed,  9 Dec 2026 11:31:14 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Wed, 09 Dec 2026 11:31:14 -0500
X-ME-Sender: <xms:UoIZa_zLXRCZKOmU9T4FL5JKY5BvhIVt6xfDeiwAfAqXyC-jJAotZw>
    <xme:UoIZa8eJBAKErEZwSH_uC6FO7qNzU0cHVvo0e1NUp8uj3R-GeU-U42xwSSnHMUHqv
    af-UyL19quRKY2TYCd_sVZTAzpBxMpHeQmlp-N86cKVdl6KNIzvdto>
X-ME-Received: <xmr:UoIZa8v7laQyGLceGiRLQucHt6591QfPQYmgvwtIxm-GMja74xhB2yPv4f9aXURtgNQfpmVastJ__HVegaEH-ng_qSOSh3ii>
X-ME-Proxy-Cause: dmFkZTFF88VryfbpUW1itbIbPP/jK5kTTEyfB5wRUQ12yEFZVxp3AIZRPj2y6QYM708hgC
    ioofcN5KZJwWugeJhvKCPNY9F42lTSSCk1wNx1wjpj8hu9B7hfOqGXHpuxnHVG98u6fUa3
    kyHfQlYzJiIx7SsUh56VZZd5zarOWClNr7fUA3trnuyak5dbO2NDNuTubEjsRAATmVdHdO
    lIOz/wOHrrEOVv22feyBR+EE+uIMJSMPUeioiPMAtE64S7wp+NnrgYARAqeSRO5P8IoqYb
    YslSZden3HTr6fi8fFMgrZ+/BGSVxMzafj3KIrYFpMoyRokrVJA/CLTLXJi7nomZ6anxUu
    3doXpU36bdenPubdw6wAl7nF6v6vhOlWaLfZr0RazhrZVlZ3XzrbrhiZSrI7dXF8tFCMBp
    2ebl3fMXyGMC8WoDG4SWrjrpkjTvZ6WV3IlynefA1rp/VniVO0yQbFzOBucCID0slOZNe/
    +4aIWpxoUnEXBODvDWPeAgLrPBOgrobvYlxviB6FX/QQT+4zp4JlcLWKfOIzmDb0k7klqF
    Wz+Tp1HLOKcMCrEpKXiOwGEzSrI/DN1efT9/bensSBxIyZ1eewZgUn0ky+MXCPwDdg+OkY
    5nFMne1CqHy+tlsxB1j1RGA8GCyctFbaLFS2asgimsn1lRKEzR1o11djWKXA
X-ME-Proxy: <xmx:UoIZa5DWVptWFBlAHEg0oXeAnPcRlvZ2m4oG1OY0oBO9_5xhJcV6Eg>
    <xmx:UoIZa8FO-reSO8Z8wpFp9yZ9K4QKlVn--OgQd9xH1hTveFG3U-_saA>
    <xmx:UoIZaxtuIXH_D4vzhrQm8krtV96R3zvBNz9clJZwsBT7S239BOU8xA>
    <xmx:UoIZa6m0x2HPw-4MnuHWSCVlwkDfU5kXwVAAF8jA6n-tJ4V_WHa5Mg>
    <xmx:UoIZa8PWWK-OwslHt6uS1et1tHS49jn9jMhBzXL6twPTv7Q7TztYUOCP>
Feedback-ID: i8dbe485b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 11:31:13 -0500 (EST)
From: Boqun Feng <boqun@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: "Ingo Molnar" <mingo@kernel.org>,
	"Will Deacon" <will@kernel.org>,
	"Boqun Feng" <boqun@kernel.org>,
	"Waiman Long" <longman@redhat.com>,
	"Gary Guo" <gary@garyguo.net>,
	"Alice Ryhl" <aliceryhl@google.com>,
	"Lyude Paul" <lyude@redhat.com>,
	"Daniel Almeida" <daniel.almeida@collabora.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	"Miguel Ojeda" <ojeda@kernel.org>,
	"Danilo Krummrich" <dakr@kernel.org>,
	linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: [GIT PULL] [PATCH 0/3] Rust synchronization changes for v7.5
Date: Wed,  9 Dec 2026 08:30:56 -0800
Message-ID: <20261209163059.79810-1-boqun@kernel.org>
X-Mailer: git-send-email 2.54.0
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

Hi Peter,

Please pull the Rust synchronization changes for v7.5 into tip.

The following changes since commit 366f9b2ba4bc7087c302c50b39f994962b759ccb:

  locking/rwsem: Don't let readers retain the lock past a queued writer (2026-12-08 15:26:19 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/boqun/linux.git tags/rust-sync-7.5

for you to fetch changes up to 1e050a2339f610f3dba0533119cf2207d0a868f2:

  rust: sync: Make `GlobalLockedBy::as_ref` unavailable if T is not Sync (2026-12-08 13:49:31 -0800)

----------------------------------------------------------------
Rust synchronization changes for v7.5

* Make `GlobalLockedBy::as_ref` unavailable if T is not Sync.

* Use the new NMI_BITS definition in selftests/bpf.

* Export lock::do_unlocked() as a public API.

----------------------------------------------------------------

Regards,
Boqun

Andreas Hindborg (1):
      rust: sync: Export lock::do_unlocked()

Boqun Feng (1):
      selftests/bpf: Use the new NMI_BITS definition

Priya Bala Govindasamy (1):
      rust: sync: Make `GlobalLockedBy::as_ref` unavailable if T is not Sync

 rust/kernel/sync/lock.rs                       | 26 +++++++++++++++++++++++++-
 rust/kernel/sync/lock/global.rs                |  5 ++++-
 tools/testing/selftests/bpf/bpf_experimental.h |  7 ++++++-
 3 files changed, 35 insertions(+), 3 deletions(-)

Andreas Hindborg (1):
  rust: sync: Export lock::do_unlocked()

Boqun Feng (1):
  selftests/bpf: Use the new NMI_BITS definition

Priya Bala Govindasamy (1):
  rust: sync: Make `GlobalLockedBy::as_ref` unavailable if T is not Sync

 rust/kernel/sync/lock.rs                      | 26 ++++++++++++++++++-
 rust/kernel/sync/lock/global.rs               |  5 +++-
 .../testing/selftests/bpf/bpf_experimental.h  |  7 ++++-
 3 files changed, 35 insertions(+), 3 deletions(-)

-- 
2.54.0 (Apple Git-157)

