Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617217;
	b=m5KOhoHv7OZWOF5emkUsm4bRppYIDAzuZTu48vp6oPb3y+tTdi6iowYx3EF51qPJvO7j
	 MfIvJ9INRAq32yauY6ufCa5U5z8NFH1YSj1OCbu9nSx31/xd97/ocwr6HeBGdz6BOBTlx
	 uOlA+Jkl96NFFt64451AbYD+IxxFSthfC69VvCB9at+GLabc8s4pkKqnA+S6IARwzIiZt
	 GHaR3v92s1yGau2vP8+TqdxHuOTUtbAdjx2i4ex0e3ANsdX1IOwIyayai2KtR346dgVwW
	 4paMAXDF4eMQKRJFc60i0cKP9p4cOiTNj4RFHCEbXA1qJZ2FNbp0Z2AvlYnfxtzWHGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j1aIazm993Z7qHfpOGD98quRbpVpNwsvPaJEaOr4E5U=;
	b=SmP3O7iTU8xk7fvcjP2Gx2EAcJsA6xjRkayf365bnMWcRCrDrAj3OU8I00RqOOvTdCH4
	 Na39lbMhPlQXuwICZya2hXQgDsik82++VtIOmQTSLyzw4EgkMyzu/3foiSoIYX4BZ4H86
	 WO/ubOwEJnSlZbzkdqB1C7kSbXbtseHy8Knqzgcgn+5LA4JHS+ioitkqstI5m7G2WQYyE
	 wAtnp4GcoWxMX2mIUvBIxxlYwOYOLiQmDoVhARBAFAgf81A/aivAiF1m7sNrqNbeasG/J
	 mA0XhqyNdXUuJP2ouUgpqlSjYsl7R+DNPy3jIwuv1OoRI7DdgLOOZT6+WmJ5SABXkng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xua6gqDC;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77909606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:53:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77909606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xua6gqDC
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so2803604eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:53:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617215; x=1799222015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j1aIazm993Z7qHfpOGD98quRbpVpNwsvPaJEaOr4E5U=;
        b=xua6gqDC7ICztSL/Av00uUY3nr0xh8mPTsQcjd4xVLjKwi53Fle/irQtXZXYI3kJRE
         C1IHjj6pjwTtStRQSTUjozexSYigMjZ5b+t75c04oJ1ReLm1NkEKlvrpY0t917CTcg0Z
         sKRw2pGPJs/4gK/Pu57SD0yYFdDGa0tbmyCeNXX4fw737ew7NgE65VaYQj+rqp46OXEW
         +xsijMsTnU9SxvpM0u82qsMOMBchmJi1PgRWwroOztr3XMDzsITp+h6+al63S3VOKkaZ
         HDBD7ohV2XIHB0ATi9rgA5Lzh2jY67QzG7M/AAVho1DVV1qJtv036+OA4/zSPQu8eY/q
         vv/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617215; x=1799222015;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j1aIazm993Z7qHfpOGD98quRbpVpNwsvPaJEaOr4E5U=;
        b=s7KsBRwY8aLOoxw+kUg316ZK8oGDnR7emmM8yiaC40dY6cKG4901kxBcYor+Ac+dFX
         B0fby+KIU2z5tYfENp2XjogCyIVnalLvAPbEzzFWX4ubOyMtJKRL/P7B175YTccw+1SH
         0dZLbdyorDIjoSZDdJwKC5WhoMIxfaE+TKTsDOVIFQ5gbKiV8fVQGlAlEeJcSTQjzRoV
         E6v6qskoQvHlQW/0JRmE4LgmbUZMu5davfOdy70GDx4BP0SeFxaGSHYWY9v1LEizN7Lq
         /zzt7YOsGBCsTxrZ1E2hu0j834oKSwGnmFOuaBgK9kuI6IFxG9YxkscCbiNIuQTEuRr6
         L9dQ==
X-Forwarded-Encrypted: i=1; AL+hErHYU00BmMAIDf1fAHx99KrryapK6XHiD+feyE0TifAH101gsgy1eUr3rRtBsUiivgW9ax38svtgdW82NdM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWP8HRYYo1IltRCIVJ+4LZwPAj8uGpfQCKXHQKOVlD6QKKpZLo
	8CaXFZDwgvTDFMwsmy437H7am+RRxgblGXwW/2bXNPgxD/pY3LEispvC
X-Gm-Gg: AZFdTZeqRH0W3fw4QZWC1GEmZeWvgLEepISUCu1TUpwIlvNgw6wwmfSolWzstfObU6u
	w2c8ZkUMoyDL9cbhx+K1jqhX1aBDQkbJ7lyuxSCLmh/rlKVZeg4280+M6WGXQzyw7PEWqho3xaK
	3Mirc8shD4GMZ0C8hTuPYNwUaHWH7IJiA1hhhIwFkxpsfvmpYOTPCy3mry16cRllKophnHOGXa2
	0QYNQFiulj2Fgm25dHL9y0Glxgocuf+nDYOTQ0lApQ2FCE9AkLOwLnsj0zJ2dmJyoRVy9V0RRup
	Dnp0um6NiaWiQjalCaxUdKjmSpyiqwT1n8yhaM/tXop2Kqz7/Ni+rXb7Af4Ux4WHEGanN96KQY4
	kMGi792YaliLsQmstG5pRXO00f2AJyt7guVIiEv9nJdSegovRYrK4yEnUnVPgHDbTVwdwHKWub8
	ocyouiSoSb0zkLgo4oH2B0Ck5RyKpEqwqzuzoQICn/SNr4PM818u8avAguevk3qnL7X0Rc0pkoL
	N+jdbp63er/mFo4U9yrT4c72qF1mnr7HO7huIhkZluZvuH3/KV9EHGNh7454xdm/FmUENXpmm17
	dN1Jvw8r1BD1ChTQi1EGF+FWQ1f97v3yNZQ8MzkL1iLzGNiVBnMG2t/RqIY3LAgRSvUlxElwxJ0
	hUHG+if6HLCDscQu/IzOaartPKaP4XhHjXoEGsni7D5trZA==
X-Received: by 2002:a05:7300:372c:b0:38d:1c2:d942 with SMTP id 5a478bee46e88-38d01c2db43mr36916426eec.22.1798617215281;
        Tue, 29 Dec 2026 23:53:35 -0800 (PST)
Received: from localhost.localdomain (ec2-3-36-107-157.ap-northeast-2.compute.amazonaws.com. [3.36.107.157])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm76874269eec.1.2026.12.29.23.53.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:53:34 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/4] ksmbd: enforce SMB3 session protection policy
Date: Wed, 30 Dec 2026 15:53:24 +0800
Message-ID: <20261230075328.247600-1-nanx95726@gmail.com>
X-Mailer: git-send-email 2.98.0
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

This series fixes how ksmbd decides whether an SMB3 session must be
signed or encrypted.  Today the server treats "a cipher was negotiated"
as "this session is encrypted": it clears sess->sign, never records a
mandatory-encryption state, and never checks on receive that a request
which should be encrypted actually is.  A client that asked for signing,
or an administrator using "server signing = mandatory", can therefore
end up on a session that accepts plaintext and unauthenticated requests.

Patch 1 records the mandatory state, keeps the negotiated signing
requirement when encryption is not required, and rejects plaintext
requests.  Reauthentication is tracked across the two NTLM rounds on the
session, the per-request flag cannot leak between commands of a
compound, and a concurrent setup cannot overwrite keys or unregister a
session being authenticated.  Requests arriving while a session is
IN_PROGRESS keep the session reference for encrypted or signed replies;
a CANCEL that fails protection checks is rejected without reaching
smb2_cancel() and without a response, and ECHO remains available without
a signature.

Patch 2 denies sessions that did not negotiate a cipher when encryption
is mandatory, covering SMB2.0/2.1, SMB 3.0/3.0.2 clients that did not
advertise SMB2_GLOBAL_CAP_ENCRYPTION, and SMB 3.1.1 clients that omit the
encryption capabilities context.  Patch 3 stops deriving encryption keys
from the all-zero key of guest sessions and makes the RDMA transform paths
require a session that actually has encryption keys.  Guest and anonymous
session setup still succeeds under mandatory encryption using the GUEST
or NULL session flags; mandatory encryption rejects plaintext traffic
from a keyless guest session, and a TREE_CONNECT to a share that requires
encryption is refused.  Patch 4 uses the full GSS session key for AES-256,
matching what the client already does, compares conn->cipher_type without
changing its endianness, and keeps authentication key output in local
buffers installed under sess->sess_key_lock after IPC.  Reauthentication
is preserved across the blocking IPC, so a session that expires during it
cannot have its live keys overwritten.

Changes in v5:
- Patch 1: track reauthentication on the session so NTLM round 2 is
  recognized, reject concurrent setup of an in-progress new session, and
  clear the work flag at the start of each SESSION_SETUP.
- Patch 1: keep encrypted/signed requests on an IN_PROGRESS session
  protected by returning an encrypted/signed error (or ECHO reply), and
  simplify the key lookup now that all three states are accepted.
- Patch 3: keep global mandatory encryption effective for guest/anonymous
  sessions via enc_required even though they have no keys; move the
  acquire/release comment and diff so the commit message matches the code.
- Patch 4: capture the reauthentication decision before IPC, route all
  success paths through the memzero cleanup, and prevent valid-session
  reauthentication from overwriting active keys if the session expires
  concurrently.

The relevant rules are in MS-SMB2 3.3.5.5.3 (session setup, steps 10 and
11), 3.3.5.5 (mandatory encryption failure conditions) and 3.3.5.2.9
(request admission).  The series applies to ksmbd-for-next tip
1779a66b47d8 and was built with the patched tree's `bzImage`.

Runtime tests used the earlier v7.4-rc4 pair and two
ksmbd-for-next-1779a66 kernels (unpatched and tip + this series),
ksmbd-tools 3.5.7 and an SMB 3.1.1 client:

  - stripping SMB2_FLAGS_SIGNED from a WRITE and rewriting its data:
    rejected with STATUS_ACCESS_DENIED, file unchanged;
  - injecting a plaintext TREE_CONNECT/WRITE: rejected with
    STATUS_ACCESS_DENIED, file unchanged;
  - guest/anonymous session setup with "smb3 encryption = mandatory":
    succeeds with no session key and no plaintext data access;
  - Kerberos AES-256-GCM: write/read succeeds and returns the original
    data;
  - plaintext SESSION_SETUP after a mandatory-encryption session:
    STATUS_ACCESS_DENIED, and the session remains usable for encrypted
    reads.

The cover letter is based on the same source tree used for the patches.


Hang Nan (4):
  ksmbd: enforce mandatory encryption and keep required signing
  ksmbd: deny sessions without negotiated encryption when mandatory
  ksmbd: do not derive encryption keys for guest sessions
  ksmbd: use the full session key for AES-256 encryption keys

 fs/smb/server/auth.c              |  57 ++++--
 fs/smb/server/auth.h              |   2 +-
 fs/smb/server/mgmt/user_session.c |   2 +
 fs/smb/server/mgmt/user_session.h |   5 +
 fs/smb/server/server.c            |  36 +++-
 fs/smb/server/smb2pdu.c           | 310 +++++++++++++++++++++++++-----
 6 files changed, 349 insertions(+), 63 deletions(-)

-- 
2.98.0

