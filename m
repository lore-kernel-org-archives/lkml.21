Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622097;
	b=cPKcC1iL16VSye1YkARxKC+9qYa6sn2sUjK1xOWXH+3EpJArR7iNfDApMNVCSOa+PyUo
	 tXD7j2BlOdqOJXk+HnWlYr63oxv1xNGRVeh2kpmVmxupE5RI+eCVluCqORLx6woyRpo7p
	 aA0keJsaIZs0frS+SGytoxeFwt5A7cxLc6vqZ4c94B3OZmyGl7s0UHU3ahpYavg9Dg/Bf
	 jpxHdt6oXkpwpQScyeq74Uc01zGHeu9NbIeY7aNjcX2URgfSKdDueC0c8asMUnVDZWHZj
	 QX1TequzAdMf0z3lyDdeNxw4Byo1RMPOY9Aq+cqKSOdaNRDH4JJf/1imPc/lCODOboA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R/1/WPxVDpBtCJ/YrebmwBsQVN7qJfyVqy2QSj/vPc0=;
	b=X1bnWb6xT/kM4pprY7le/lZZj40WXbx0ClZzTehoGjmfHmu898G5N8q4BZPH/6iLMirP
	 ar4lxMpZeY84B5RBXaqBO4RHsHq4o/zI3uxJdV0kiG28oTzOp0Hsvt9dsVRfB90T04g8a
	 CJERUEO+CrXS/G0OpUTj5U0+RbkK89eFi7g8jKhM8q2Rqu106Z9XDvBXXPkEJWhmRW1fO
	 ywRNjoRSvVsBRYaq5fy9lTmq5CoOiGLWIP7FxQBvpi1DA/lUodQvQZd2VDqPgn/OT6unN
	 niOj7xQO5F67AQwS8LOCbXl++xwNCmPIzm2QIVUAm/5TZ9+IPv3z15EIvagVoij4+Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YblsuTyS;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51ACE606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51ACE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YblsuTyS
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38ada2def17so6830683eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622096; x=1799226896; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R/1/WPxVDpBtCJ/YrebmwBsQVN7qJfyVqy2QSj/vPc0=;
        b=YblsuTySId205lrvUSJ0iCDiEMNBQCoKroJ3dbovsc6K9d6O+oc2XNzJI8T329PUFt
         PBVglUkkKXwfLBgsKLssJdQCdsGrVUlGrgonBBOFMakszkVe1P9q+2HmKrYWkcfGbxb4
         oIcF6vFAgL9klW4mnpChDXoeQkuezAATuQ5PaAj+CvlDbXlSoOwyNjO8Qsu+Axq6xS/U
         XMy/zccldYGBWg/hM5egklPWBwOIMV5dj1hOi9QGneAR0D+g4AojzcMtawCyJmC7WEc3
         lgUZkozOOj7st9AbMLkdleQvqt3LuwjXIm0vBKDJwBqMQQWXhFC99EwahH+eZrzU7ctf
         vBQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622096; x=1799226896;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R/1/WPxVDpBtCJ/YrebmwBsQVN7qJfyVqy2QSj/vPc0=;
        b=Ayu3YLpN/5LSpz0+rgeYpM1++NoW9IvBNJ63wQZx6oKQu/LIBYtT3b76eBqJ5RLGmg
         YPxy6rjit/sIgKXxCgrlyvAGYb72gcfYRAngvDFh3DL7NtghL9W66U7vLvqAKXIFKE84
         w6Jjmo0Y6wpy6Fll/7zorU/r4JwdbiXGUUip7/nBRYZ+6KXiOTW3ZdHiGzdvxA+0HZCG
         3DqlB1jQwlETQRDoluANd11E8o2mDyQz0ACHA7KzCHq5Z6tsQHAj+aYXZw81YELWbDNY
         17IYVGlYntwZSpcACkwX/BNoxXTNbcoOleCf7p8q5kLL0xW4xb3TT4NAuZwp3l7tFj+y
         5h6Q==
X-Forwarded-Encrypted: i=1; AL+hErHMtJZKPXWn8GHX+LTGuA9Q0LyFDcCaRsG+5cACEq1ZVYg40w7JU/4pMXFHlmYkldRndPkDLpLszZ8nd8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCTGimxH3l+xW4Ylzk/Lvhy3dYTzL2AIXYh74yl58hnL8RQ6pz
	T9R6ho8zdJvIcqqWDL2ruwNHIlGUkGCXVkOQ1QBujd7iiXgCxN+dEH9o
X-Gm-Gg: AZFdTZe5Cr9StWFNRAPMIlsJbHBra4m1wWZGhxbAwQdxIHfR1dSWHFDXYM88MSJg5Qs
	D02yBhPSPfsDSRHp+anrOwmahmgwOJ9bg9lg3hUBsImsvuSYWm2+He7A5UyJ0c914SpGgo2xsZF
	ksZUocwSmYYSjwqG9UGskPJPevp5KS+BOYlVFNTunBNCN9/3IpiSROO3rXDisKgYE2a0t4KuW85
	QCRwP07NDDfQV7qw7UYvUiP+JHvuEhUjdmcWZbbdWGQAd5J5+95xtQVgk6bHNOYF5s/rqUArdhb
	aJUYgDMtK0vD0ZBc0M7dicSs91qD599hYd+UEf8cQo/QM8rxbyeRXPHcNjGbCP0VuJXwI35pjIC
	RhqT2dp9iaJYjU/v+/orvqepc+YlzTDXOZUM0xTRFxYNKzhTTJ82QBmc/nacKa0NPlGjVuwmgr0
	AjqPiDSnkcOCNtMTW/51ZjoENGmYGnQsgT4G6XMr+mZ0/w0LmKx5pUQ2Q7Ra6MHAzrLRpt0k2aT
	H2yo4FxwivaIrWZQ59QCrOo7GunABlFMdqH15oB99ILl/89TMwVaclyoV+RLORWtByE7LCcA0Wr
	LgKigITHrDFpMGefqYLlIuamx2NawG1JjAtLjsavHfZn1lyEI4O+X+KW2zk2Kgc0kDqDMVKUQwu
	5dXbRV563XffO2ELJrn8nXZrt77GjMhivJxfLa8CLoS3bGscxfy9vqUpOOEJ/UdvI+d3d
X-Received: by 2002:a05:7300:80c2:b0:38d:1580:d24c with SMTP id 5a478bee46e88-38d15813734mr33196652eec.21.1798622096293;
        Wed, 30 Dec 2026 01:14:56 -0800 (PST)
Received: from localhost.localdomain (ec2-13-214-34-247.ap-southeast-1.compute.amazonaws.com. [13.214.34.247])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm51803170eec.13.2026.12.30.01.14.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:14:55 -0800 (PST)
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
Subject: [PATCH v6 0/4] ksmbd: enforce SMB3 session protection policy
Date: Wed, 30 Dec 2026 17:14:34 +0800
Message-ID: <20261230091438.302297-1-nanx95726@gmail.com>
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
requests.  Reauthentication is serialized on the session, tracked across
the two NTLM rounds, and reported through the same SessionFlags as the
initial setup.  Concurrent requests while a session is IN_PROGRESS keep
the reference only for commands the old or newly published keys can
protect; a CANCEL that fails protection checks is rejected without
reaching smb2_cancel() and without a response, and ECHO remains
available without a signature.

Patch 2 denies sessions that did not negotiate a cipher when encryption
is mandatory, covering SMB2.0/2.1, SMB 3.0/3.0.2 clients that did not
advertise SMB2_GLOBAL_CAP_ENCRYPTION, and SMB 3.1.1 clients that omit the
encryption capabilities context.  Patch 3 stops deriving encryption keys
from the all-zero key of guest sessions, preserves guest SessionFlags and
signing, rejects related SESSION_SETUP in encrypted compounds, and makes
the RDMA transform paths require a session that actually has encryption
keys.  Patch 4 records the authentication key length and uses the full
key for AES-256 derivation, stages and wipes key material, and installs
sess->sess_key before signing is enabled.

Changes in v6:
- 0001: serialize session setup/reauthentication with a per-session
  mutex and revalidate the setup mode under the lock; mark a failed
  initial setup EXPIRED before unregistering it; reject concurrent
  reauthentication start with cmpxchg; do not clear sess->reauth on
  binding failures; handle reconnect during destroy_previous_session;
  set SMB2_SESSION_FLAG_ENCRYPT_DATA_LE on reauthentication; protect the
  Kerberos expiry transition with auth_lock trylock (request path and
  expiry worker) so it cannot race with a ticket refresh or resurrect an
  expired/logged-off session; keep expired reauthentication command
  handling; publish sess->enc and sess->sign only after signing-key
  derivation; use release/acquire ordering.
- 0003: preserve guest/anonymous SessionFlags and signing under global
  mandatory encryption; reject related SESSION_SETUP in encrypted
  compounds; zero-initialize struct channel.
- 0004: order sess->sess_key installation before signing; add acquire
  readers; trim duplicated commit-message text; add the Fixes tag for
  AES-256 key truncation.

Hang Nan (4):
  ksmbd: enforce mandatory encryption and keep required signing
  ksmbd: deny sessions without negotiated encryption when mandatory
  ksmbd: do not derive encryption keys for guest sessions
  ksmbd: use the full session key for AES-256 encryption keys

 fs/smb/server/auth.c              |  62 +++-
 fs/smb/server/auth.h              |   2 +-
 fs/smb/server/mgmt/user_session.c |  23 +-
 fs/smb/server/mgmt/user_session.h |   7 +
 fs/smb/server/server.c            |  42 ++-
 fs/smb/server/smb2pdu.c           | 496 +++++++++++++++++++++++++-----
 6 files changed, 537 insertions(+), 95 deletions(-)

-- 
2.98.0
